

-- INSERT INTO branch(
--     branch_id,
--     street,
--     city,
--     postcode
-- )
-- VALUES (2, "Woodhouse Lane", "Leeds", "LS4 2EN");

CREATE TABLE Staff(
    staff_id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    role TEXT,
    branch_id INTEGER,
    FOREIGN KEY(branch_id) REFERENCES branch(branch_id)
);


