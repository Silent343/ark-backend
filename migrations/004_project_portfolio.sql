-- Hide deleted projects without breaking the append-only project audit trail.
ALTER TABLE teluria.projects ADD COLUMN deleted_at timestamptz;

CREATE TABLE teluria.project_favorites (
  project_id text NOT NULL,
  user_id text NOT NULL,
  PRIMARY KEY (project_id, user_id),
  FOREIGN KEY (project_id, user_id) REFERENCES teluria.members(project_id, user_id) ON DELETE CASCADE
);
CREATE INDEX project_favorites_user_idx ON teluria.project_favorites(user_id);
