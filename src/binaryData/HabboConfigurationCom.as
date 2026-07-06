package
{
   import com.sulake.bootstrap.HabboConfigurationManagerBootstrap;
   import com.sulake.habbo.configuration.HabboConfigurationManager;
   import com.sulake.iid.IIDHabboConfigurationManager;
   import mx.core.SimpleApplication;
   
   [SecureSWF(rename="false")]
   public class HabboConfigurationCom extends SimpleApplication
   {
      
      public static var requiredClasses:Array = new Array(HabboConfigurationManagerBootstrap,IIDHabboConfigurationManager,HabboConfigurationManager);
      
      public static var manifest:Class = manifest_xml$a2d94b1056fdb92a7443238ac9c780a91481038604;
      
      public static var common_configuration:Class = _SafeCls_445;
      
      public static var localization_configuration:Class = localization_configuration_txt$4972008211baaad94ab338a137f2e255933925751;
      
      public function HabboConfigurationCom()
      {
         super();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_445 = "common_configuration_txt$acdf4ad3db370f966ebc3544fbccda38-612929851"
 */
