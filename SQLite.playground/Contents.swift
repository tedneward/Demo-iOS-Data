import UIKit
import SQLite3

var greeting = "Hello, playground"

// {{## BEGIN create-database ##}}
// Create database
let dbFile = NSHomeDirectory() + "/Documents/scores.db"
if FileManager.default.fileExists(atPath: dbFile) {
    // Clearing out old database
    print("Old database exists; removing")
    try? FileManager.default.removeItem(atPath: dbFile)
}
print("Creating database at \(dbFile)")
var db : OpaquePointer? = nil
var result = sqlite3_open(dbFile, &db)
print("sqlite3_open: \(result)")
// {{## END create-database ##}}

// {{## BEGIN create-table ##}}
// Create the table if it doesn't exist
let createSQL = "CREATE TABLE IF NOT EXISTS people" +
    "(id INTEGER PRIMARY KEY, " +
    "name TEXT)"
var errMsg: UnsafeMutablePointer<Int8>? = nil
result = sqlite3_exec(db, createSQL, nil, nil, &errMsg)
print("create table PEOPLE: \(result)")
// {{## END create-table ##}}

// {{## BEGIN insert ##}}
// Insert some people
let insertSQL = "INSERT INTO people VALUES(?, ?)"
// Bind our first values: 1 and "Fred Flintstone"
var insertStmt : OpaquePointer?
if sqlite3_prepare(db, insertSQL, -1, &insertStmt, nil) != SQLITE_OK {
    print("error in preparing insert; aborting")
}
if sqlite3_bind_int(insertStmt, 1, 1) == SQLITE_OK &&
    sqlite3_bind_text(insertStmt, 2, "Fred Flintstone", -1, nil) == SQLITE_OK {
    if sqlite3_step(insertStmt) == SQLITE_DONE {
        print("Data inserted successfully")
    }
    else {
        print("Unexpected result")
    }
}
else {
    print("Unexpected result")
}
sqlite3_finalize(insertStmt)
// {{## END insert ##}}

// Bind our second values: 2 and "Wilma Flintstone"
if sqlite3_prepare(db, insertSQL, -1, &insertStmt, nil) != SQLITE_OK {
    print("error in preparing insert; aborting")
}
if sqlite3_bind_int(insertStmt, 1, 2) == SQLITE_OK &&
    sqlite3_bind_text(insertStmt, 2, "Wilma Flintstone", -1, nil) == SQLITE_OK {
    if sqlite3_step(insertStmt) == SQLITE_DONE {
        print("Data inserted successfully")
    }
    else {
        print("Unexpected result")
    }
}
else {
    print("Unexpected result")
}

// Bind our third values: 3 and "Barney Rubble"
if sqlite3_prepare(db, insertSQL, -1, &insertStmt, nil) != SQLITE_OK {
    print("error in preparing insert; aborting")
}
if sqlite3_bind_int(insertStmt, 1, 3) == SQLITE_OK &&
    sqlite3_bind_text(insertStmt, 2, "Barney Rubble", -1, nil) == SQLITE_OK {
    if sqlite3_step(insertStmt) == SQLITE_DONE {
        print("Data inserted successfully")
    }
    else {
        print("Unexpected result")
    }
}
else {
    print("Unexpected result")
}

// {{## BEGIN query-people ##}}
// Query the database
let selectAll = "SELECT * FROM people"
var selectStmt : OpaquePointer?
if sqlite3_prepare(db, selectAll, -1, &selectStmt, nil) != SQLITE_OK {
    print("error in preparing query; aborting")
}
print("ID | NAME")
print("-- | -------------")
while sqlite3_step(selectStmt) == SQLITE_ROW {
    let id = sqlite3_column_int(selectStmt, 0)
    let name = String(cString: sqlite3_column_text(selectStmt, 1)) as NSString
    print("\(id)  | \(name)")
}
sqlite3_finalize(selectStmt)
// {{## END query-people ##}}

// {{## BEGIN close-database ##}}
sqlite3_close(db)
// {{## END close-database ##}}
