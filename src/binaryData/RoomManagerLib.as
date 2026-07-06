package
{
   import com.sulake.bootstrap.RoomManagerBootstrap;
   import com.sulake.iid.IIDRoomManager;
   import mx.core.SimpleApplication;
   
   [SecureSWF(rename="false")]
   public class RoomManagerLib extends SimpleApplication
   {
      
      public static var manifest:Class = _SafeCls_1141;
      
      public static var requiredClasses:Array = new Array(RoomManagerBootstrap,IIDRoomManager);
      
      public function RoomManagerLib()
      {
         super();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1141 = "manifest_xml$d2bb0c665120db13acfbaa464cb148a4-2082972890"
 */
