// *****PLEASE ENTER YOUR DETAILS BELOW*****
// T6-rm-mongo.mongodb.js

// Student ID: 33524378
// Student Name: Tan Yan Yi

// Comments for your marker:

// ===================================================================================
// DO NOT modify or remove any of the comments below (items marked with //)
// ===================================================================================

// Use (connect to) your database - you MUST update xyz001
// with your authcate username

use("ytan0299");

// (b)
// PLEASE PLACE REQUIRED MONGODB COMMAND TO CREATE THE COLLECTION HERE
// YOU MAY PICK ANY COLLECTION NAME
// ENSURE that your query is formatted and has a semicolon
// (;) at the end of this answer

// Drop collection
db.team_record.drop();

// Create collection and insert documents
db.team_record.insertMany([
    {
      "_id": 1,
      "carn_name": "RM Spring Series Clayton 2024",
      "carn_date": "22-Sep-2024",
      "team_name": "Spurs",
      "team_leader": {
          "name": "David Ong",
          "phone": "0487654321",
          "email": "davidong2893@student.monash.edu"
      },
      "team_no_of_members": 3,
      "team_members": [
          {
              "competitor_name": "John Lee",
              "competitor_phone": "0412345678",
              "event_type": "5 Km Run",
              "entry_no": 1,
              "starttime": "09:30:00",
              "finishtime": "10:00:00",
              "elapsedtime": "00:30:00"
          },
          {
              "competitor_name": "Li Hom",
              "competitor_phone": "0400123456",
              "event_type": "5 Km Run",
              "entry_no": 5,
              "starttime": "09:30:00",
              "finishtime": "10:00:00",
              "elapsedtime": "00:30:00"
          },
          {
              "competitor_name": "David Ong",
              "competitor_phone": "0487654321",
              "event_type": "5 Km Run",
              "entry_no": 4,
              "starttime": "09:30:00",
              "finishtime": "10:15:00",
              "elapsedtime": "00:45:00"
          }
      ]
  },
  {
      "_id": 2,
      "carn_name": "RM Spring Series Caulfield 2024",
      "carn_date": "05-Oct-2024",
      "team_name": "Chicago Bulls",
      "team_leader": {
          "name": "Marcus Lim",
          "phone": "0466667777",
          "email": "marcuslim277@gmail.com"
      },
      "team_no_of_members": 3,
      "team_members": [
          {
              "competitor_name": "John Lee",
              "competitor_phone": "0412345678",
              "event_type": "5 Km Run",
              "entry_no": 1,
              "starttime": "09:00:00",
              "finishtime": "09:30:00",
              "elapsedtime": "00:30:00"
          },
          {
              "competitor_name": "Marcus Lim",
              "competitor_phone": "0466667777",
              "event_type": "5 Km Run",
              "entry_no": 9,
              "starttime": "09:00:00",
              "finishtime": "09:30:00",
              "elapsedtime": "00:30:00"
          },
          {
              "competitor_name": "David Ong",
              "competitor_phone": "0487654321",
              "event_type": "5 Km Run",
              "entry_no": 4,
              "starttime": "09:00:00",
              "finishtime": "09:40:00",
              "elapsedtime": "00:40:00"
          }
      ]
  },
  {
      "_id": 3,
      "carn_name": "RM Summer Series Caulfield 2025",
      "carn_date": "02-Feb-2025",
      "team_name": "Spurs",
      "team_leader": {
          "name": "John Wick",
          "phone": "0472879389",
          "email": "johnwick66@gmail.com"
      },
      "team_no_of_members": 3,
      "team_members": [
          {
              "competitor_name": "David Ong",
              "competitor_phone": "0487654321",
              "event_type": "5 Km Run",
              "entry_no": 4,
              "starttime": "08:30:00",
              "finishtime": "09:00:00",
              "elapsedtime": "00:30:00"
          },
          {
              "competitor_name": "Ethan Kong",
              "competitor_phone": "0433221100",
              "event_type": "5 Km Run",
              "entry_no": 11,
              "starttime": "08:30:00",
              "finishtime": "09:10:00",
              "elapsedtime": "00:40:00"
          },
          {
              "competitor_name": "John Wick",
              "competitor_phone": "0472879389",
              "event_type": "5 Km Run",
              "entry_no": 6,
              "starttime": "08:30:00",
              "finishtime": "09:00:00",
              "elapsedtime": "00:30:00"
          }
      ]
  },
  {
      "_id": 4,
      "carn_name": "RM Autumn Series Clayton 2025",
      "carn_date": "15-Mar-2025",
      "team_name": "Lakers",
      "team_leader": {
          "name": "Tom Brown",
          "phone": "0404040404",
          "email": "tombrown@gmail.com"
      },
      "team_no_of_members": 2,
      "team_members": [
          {
              "competitor_name": "Li Hom",
              "competitor_phone": "0400123456",
              "event_type": "3 Km Community Run/Walk",
              "entry_no": 5,
              "starttime": "08:00:00",
              "finishtime": "08:20:00",
              "elapsedtime": "00:20:00"
          },
          {
              "competitor_name": "Tom Brown",
              "competitor_phone": "0404040404",
              "event_type": "3 Km Community Run/Walk",
              "entry_no": 7,
              "starttime": "08:00:00",
              "finishtime": "08:20:00",
              "elapsedtime": "00:20:00"
          }
      ]
  },
  {
      "_id": 5,
      "carn_name": "RM Winter Series Caulfield 2025",
      "carn_date": "29-Jun-2025",
      "team_name": "Thunders",
      "team_leader": {
          "name": "Grace Liu",
          "phone": "0409090909",
          "email": "grace.liu@gmail.com"
      },
      "team_no_of_members": 3,
      "team_members": [
          {
              "competitor_name": "Adeline Chang",
              "competitor_phone": "0423456789",
              "event_type": "21.1 Km Half Marathon",
              "entry_no": 3,
              "starttime": "08:00:00",
              "finishtime": "10:00:00",
              "elapsedtime": "02:00:00"
          },
          {
              "competitor_name": "Yet Ge",
              "competitor_phone": "0444443333",
              "event_type": "21.1 Km Half Marathon",
              "entry_no": 10,
              "starttime": "08:00:00",
              "finishtime": "10:00:00",
              "elapsedtime": "02:00:00"
          },
          {
              "competitor_name": "Grace Liu",
              "competitor_phone": "0409090909",
              "event_type": "21.1 Km Half Marathon",
              "entry_no": 8,
              "starttime": "08:00:00",
              "finishtime": "10:00:00",
              "elapsedtime": "02:00:00"
          }
      ]
  }
]);

// List all documents you added
db.team_record.find();

// (c)
// PLEASE PLACE REQUIRED MONGODB COMMAND/S FOR THIS PART HERE
// ENSURE that your query is formatted and has a semicolon
// (;) at the end of this answer
db.team_record.find(
  {
    "team_members.event_type": { "$in": ["5 Km Run", "10 Km Run"] }
  },
  {
    "_id": 0,
    "carn_date": 1,
    "carn_name": 1,
    "team_name": 1,
    "team_leader.name": 1
  }
);


// (d)
// PLEASE PLACE REQUIRED MONGODB COMMAND/S FOR THIS PART HERE
// ENSURE that your query is formatted and has a semicolon
// (;) at the end of this answer


// (i) Add new team
db.team_record.insertOne({
  "_id": 6,
  "carn_name": "RM WINTER SERIES CAULFIELD 2025",
  "carn_date": "29-Jun-2025",
  "team_name": "The Great Runners",
  "team_leader": {
      "name": "Jackson Bull",
      "phone": "0422412524",
      "email": "jacksonbull2671@student.monash.edu"
  },
  "team_no_of_members": 1,
  "team_members": [
      {
          "competitor_name": "Jackson Bull",
          "competitor_phone": "0422412524",
          "event_type": "5 Km Run",
          "entry_no": 3,
          "starttime": "-",
          "finishtime": "-",
          "elapsedtime": "-"
      }
  ]
});


// Illustrate/confirm changes made
db.team_record.find(
  {
    "team_name": "The Great Runners"
  },
  {
    "_id": 0,
    "carn_date": 1,
    "carn_name": 1,
    "team_name": 1,
    "team_leader.name": 1,
    "team_no_of_members": 1,
    "team_members": 1
  }
);


// (ii) Add new team member
db.team_record.updateOne(
  {
    "team_name": "The Great Runners"
  },
  {
    "$push": {
      "team_members": {
        "competitor_name": "Steve Bull",
        "competitor_phone": "0422251427",
        "event_type": "10 Km Run",
        "entry_no": 2,
        "starttime": "-",
        "finishtime": "-",
        "elapsedtime": "-"
      }
    },
    "$inc": { "team_no_of_members": 1 }
  }
);


// Illustrate/confirm changes made
db.team_record.find(
  {
    "team_name": "The Great Runners"
  },
  {
    "_id": 0,
    "carn_date": 1,
    "carn_name": 1,
    "team_name": 1,
    "team_leader.name": 1,
    "team_no_of_members": 1,
    "team_members": 1
  }
);

