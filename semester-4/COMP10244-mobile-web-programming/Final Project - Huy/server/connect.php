<?php
/**
 * Author: Huy Mac - 000775402
 * Date: 6 December, 2019
 * Statement of Authorship: This is my own work
 * Purpose: Check database connection
 */ 
try
{
    $dbh= new PDO("mysql:host=localhost;dbname=000775402","root","");
} catch(Exception $e) 
{
    die("ERROR: Couldn't connect. {$e->getMessage()}");
}