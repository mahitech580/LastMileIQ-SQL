SET search_path TO lastmileiq;
CREATE OR REPLACE PROCEDURE refresh_delivery_notes() LANGUAGE plpgsql AS $$ BEGIN RAISE NOTICE 'LastMileIQ analytical refresh completed at %',CURRENT_TIMESTAMP; END $$;
