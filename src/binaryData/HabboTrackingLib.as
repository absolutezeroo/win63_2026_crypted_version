package
{
   import com.sulake.bootstrap.HabboTrackingBootstrap;
   import com.sulake.iid.IIDHabboTracking;
   import mx.core.SimpleApplication;
   
   [SecureSWF(rename="false")]
   public class HabboTrackingLib extends SimpleApplication
   {
      
      public static var manifest:Class = _SafeCls_1137;
      
      public static var requiredClasses:Array = new Array(HabboTrackingBootstrap,IIDHabboTracking);
      
      public function HabboTrackingLib()
      {
         super();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1137 = "manifest_xml$ab40b9125a503ab917973279a98e8f65-166429373"
 */
