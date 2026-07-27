CREATE TABLE users (
  id SERIAL PRIMARY KEY,
  name VARCHAR(100) NOT NULL,
  email VARCHAR(150) UNIQUE NOT NULL,
  password_hash VARCHAR(255) NOT NULL,
  created_at TIMESTAMP DEFAULT NOW()
);

CREATE TABLE land_use_types (
  id SERIAL PRIMARY KEY,
  name VARCHAR(100) UNIQUE NOT NULL
);

CREATE TABLE land_submissions (
  id SERIAL PRIMARY KEY,
  user_id INTEGER NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  land_size_acres NUMERIC(10,2) NOT NULL CHECK (land_size_acres > 0),
  location_lat NUMERIC(9,6) NOT NULL,
  location_lng NUMERIC(9,6) NOT NULL,
  soil_type VARCHAR(50),
  recommended_use_id INTEGER REFERENCES land_use_types(id),
  created_at TIMESTAMP DEFAULT NOW()
);

INSERT INTO land_use_types (name) VALUES
  ('Solar Farm'), ('Tree Plantation'), ('Warehouse'),
  ('Commercial Parking'), ('Sports Ground'), ('Industrial Development');