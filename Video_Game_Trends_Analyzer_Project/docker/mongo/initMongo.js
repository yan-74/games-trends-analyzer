const dbName = "Video_Game_Trends_Analyzer_Production";
const appUser = "appuser";
const appPass = "apppass";

// Create a new database and switch to it
db = db.getSiblingDB(dbName);

// Create a non admin user with read and write privileges for the database
db.createUser({
    user: appUser,
    pwd: appPass,
    roles: [
        { role: "readWrite", db: dbName }
    ]
});

//confirm msg to check
print(`Created app user '${appUser}' w readWrite role`);
