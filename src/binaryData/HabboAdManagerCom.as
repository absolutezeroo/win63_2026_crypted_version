package
{
   import com.sulake.bootstrap.AdManagerBootstrap;
   import com.sulake.iid.IIDHabboAdManager;
   import mx.core.SimpleApplication;
   
   [SecureSWF(rename="false")]
   public class HabboAdManagerCom extends SimpleApplication
   {
      
      public static var manifest:Class = manifest_xml$cba9a58e5e948ac405ff88924c5ed790329579280;
      
      public static var requiredClasses:Array = new Array(AdManagerBootstrap,IIDHabboAdManager);
      
      public function HabboAdManagerCom()
      {
         super();
      }
   }
}

