@echo off
echo Setting up CURE SYNC database...

echo Creating database and tables...
mysql -u root -pdevashya < database_setup.sql
echo Database 'health' created successfully!

echo Creating skin conditions tables and sample data...
mysql -u root -pdevashya health < cure_sync_schema.sql
echo Skin conditions data imported successfully!

echo Database setup complete!
pause
