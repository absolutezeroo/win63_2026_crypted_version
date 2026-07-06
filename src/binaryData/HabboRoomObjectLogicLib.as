package
{
   import com.sulake.bootstrap.RoomObjectFactoryBootstrap;
   import com.sulake.iid.IIDRoomObjectFactory;
   import mx.core.SimpleApplication;
   
   [SecureSWF(rename="false")]
   public class HabboRoomObjectLogicLib extends SimpleApplication
   {
      
      public static var manifest:Class = _SafeCls_1140;
      
      public static var requiredClasses:Array = new Array(RoomObjectFactoryBootstrap,IIDRoomObjectFactory);
      
      public function HabboRoomObjectLogicLib()
      {
         super();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1140 = "manifest_xml$d109273505ec1c6fd6f935e7b4900877-711988070"
 */
