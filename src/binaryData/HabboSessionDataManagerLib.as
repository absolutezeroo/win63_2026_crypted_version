package
{
   import com.sulake.bootstrap.SessionDataManagerBootstrap;
   import com.sulake.iid.IIDSessionDataManager;
   import mx.core.SimpleApplication;
   
   [SecureSWF(rename="false")]
   public class HabboSessionDataManagerLib extends SimpleApplication
   {
      
      public static var requiredClasses:Array = new Array(SessionDataManagerBootstrap,IIDSessionDataManager);
      
      public static var manifest:Class = manifest_xml$a39cf4a95e710df8e84e686a550a54d0798375989;
      
      public static var loading_icon:Class = loading_icon_png$9ac2e2a4fd9bd4d783baa4b8a08581e41603013542;
      
      public function HabboSessionDataManagerLib()
      {
         super();
      }
   }
}

