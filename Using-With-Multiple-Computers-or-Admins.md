# Multiple Configurations

~~The PSGoogle config creation process creates the configuration XML with encrypted contents specific to the computer and user that's loading the configuration.~~

~~A new PSGoogle config file will need to be created for each computer and user pair that will be using the configuration by running _Set-PSGoogleConfig_ after importing the module on the new computer.~~

~~This is done to safeguard your domain by limiting access to admin level privileges to only those that should have them.~~


PSGSuite 2.0.0 uses a single file configuration stored outside of the module folder. If you intend to use the module with more than one account on the same machine, you will want to create your configuration with an AES key to encrypt. Here are a couple different ways to do that:

## 1) Pass the key as the first argument when importing the module

This allows you to specify the key to use on module import

```powershell
$key = [Byte[]]@(1..16) # Don't actually use something this easy to replicate, this is just an example

Import-Module PSGSuite -ArgumentList $key

$props = @{
    ConfigName             = "client1"
    P12KeyPath             = "C:\P12s\PSGSuite-theirdomain.p12"
    AppEmail               = "psgsuite@theirdomain.iam.gserviceaccount.com"
    AdminEmail             = "admin@theirdomain.io"
    CustomerID             = "C092xxxxxx"
    Domain                 = "theirdomain.io"
    Preference             = "CustomerID"
    ServiceAccountClientID = "12399898494949494994949"
}

Set-PSGSuiteConfig @props
```

## 2) Create a function called Import-SCRTKey that performs the import

PSGSuite looks for this function on import and defaults to this functions output if no arguments are passed during module load. This allows you to store the key somewhere safe like a database or a certificate store and have a little more flexibility for key retrieval

```powershell
Import-Module PSGSuite # no key is needed if Import-SCRTKey exists and returns a byte array

$props = @{
    ConfigName             = "client1"
    P12KeyPath             = "C:\P12s\PSGSuite-theirdomain.p12"
    AppEmail               = "psgsuite@theirdomain.iam.gserviceaccount.com"
    AdminEmail             = "admin@theirdomain.io"
    CustomerID             = "C092xxxxxx"
    Domain                 = "theirdomain.io"
    Preference             = "CustomerID"
    ServiceAccountClientID = "12399898494949494994949"
}

Set-PSGSuiteConfig @props
```