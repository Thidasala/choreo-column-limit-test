import ballerina/http;

// Mirrors the customer's "Data Object Mapping" shape (CS0384139).
type DataObjectMapping record {|
    string viewName;
    string[] columns;
    string[] orderBy;
    string clientFilterColumn;
    string clientFilterType;
    string[] applicationMappings;
|};

// Case A: plain top-level string array (SimpleArray editor in the console).
configurable string[] columns = ?;

// Case B: array of records with a nested columns array (ObjectArray editor).
configurable DataObjectMapping[] dataObjectMappings = ?;

// Case C: single record (closest to the customer's JSON as written).
configurable DataObjectMapping dataObjectMapping = ?;

// Listener port (Choreo endpoint expects 9090; override only for local runs).
configurable int port = 9090;

service / on new http:Listener(port) {

    // Returns how many entries reached the runtime for each configurable.
    resource function get counts() returns json {
        int[] perMapping = from DataObjectMapping m in dataObjectMappings
            select m.columns.length();
        return {
            topLevelColumns: columns.length(),
            mappingCount: dataObjectMappings.length(),
            columnsPerMapping: perMapping,
            singleRecordColumns: dataObjectMapping.columns.length()
        };
    }

    // Echoes the full values so the stored order and content can be checked.
    resource function get values() returns json {
        return {
            columns: columns,
            dataObjectMappings: dataObjectMappings.toJson(),
            dataObjectMapping: dataObjectMapping.toJson()
        };
    }
}
