package
{
   import com.sulake.bootstrap.RoomEngineBootstrap;
   import com.sulake.iid.IIDRoomEngine;
   import mx.core.SimpleApplication;
   
   [SecureSWF(rename="false")]
   public class HabboRoomEngineCom extends SimpleApplication
   {
      
      public static var manifest:Class = manifest_xml$928b1b7e2345cd57c47ee4a8003f0f55796370073;
      
      public static var requiredClasses:Array = new Array(RoomEngineBootstrap,IIDRoomEngine);
      
      public function HabboRoomEngineCom()
      {
         super();
      }
   }
}

