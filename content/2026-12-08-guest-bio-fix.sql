-- Guest post GP-93374 (Henry Tyson): the editor published it without the ShapiroPR affiliation,
-- which the author did not confirm. The author box reads guest_posts, so drop the firm and its link there too.
UPDATE guest_posts SET author_bio = 'Henry Tyson writes about PR and earned media for founders and small brands.', author_website = NULL WHERE ref = 'GP-93374';
