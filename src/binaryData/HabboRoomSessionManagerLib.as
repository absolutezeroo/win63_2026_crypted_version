package
{
   import com.sulake.bootstrap.RoomSessionManagerBootstrap;
   import com.sulake.iid.IIDHabboRoomSessionManager;
   import mx.core.SimpleApplication;
   
   [SecureSWF(rename="false")]
   public class HabboRoomSessionManagerLib extends SimpleApplication
   {
      
      public static var manifest:Class = manifest_xml$97fdcef586509162f99ebcebf467788a212797448;
      
      public static var requiredClasses:Array = new Array(RoomSessionManagerBootstrap,IIDHabboRoomSessionManager);
      
      public function HabboRoomSessionManagerLib()
      {
         super();
      }
   }
}

