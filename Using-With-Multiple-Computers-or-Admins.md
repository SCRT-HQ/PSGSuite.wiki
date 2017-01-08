The PSGoogle config creation process creates the configuration XML with encrypted contents specific to the computer and user that's loading the configuration. 

A new PSGoogle config file will need to be created for each computer and user pair that will be using the configuration by running _Set-PSGoogleConfig_ after importing the module on the new computer.

This is done to safeguard your domain by limiting access to admin level privileges to only those that should have them.