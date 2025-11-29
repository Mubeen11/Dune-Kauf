# Supabase Database Setup Instructions

## Step 1: Access Supabase Dashboard
1. Go to https://mtwrjogexkmmhmrznfhy.supabase.co
2. Log in to your Supabase account

## Step 2: Create Products Table
1. In the Supabase dashboard, click on the **SQL Editor** in the left sidebar
2. Click **New Query**
3. Copy the entire contents of `supabase-setup.sql` file
4. Paste it into the SQL editor
5. Click **Run** to execute the script

This will:
- Create the `products` table with the correct schema
- Enable Row Level Security (RLS) for data protection
- Create a policy allowing public read access (anonymous users can view products)
- Insert all 9 existing products from your current data
- Set up the ID sequence for future inserts

## Step 3: Verify the Setup
1. Click on **Table Editor** in the left sidebar
2. Select the `products` table
3. You should see all 9 products listed

## Step 4: Test the Application
1. Run `npm run dev` in your terminal
2. Navigate to the shop page
3. Products should now load from Supabase!

## Important Notes
- The RLS policy allows **read-only** access for anonymous users
- To allow users to add/edit/delete products, you'll need to create additional policies
- Your anon key is safe to use in the frontend for read operations
