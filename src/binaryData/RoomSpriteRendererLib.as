package
{
   import com.sulake.bootstrap.RoomRendererFactoryBootstrap;
   import com.sulake.iid.IIDRoomRendererFactory;
   import mx.core.SimpleApplication;
   
   [SecureSWF(rename="false")]
   public class RoomSpriteRendererLib extends SimpleApplication
   {
      
      public static var manifest:Class = manifest_xml$2d28879ec9dfde0de6bbce311faed9df1968977901;
      
      public static var requiredClasses:Array = new Array(RoomRendererFactoryBootstrap,IIDRoomRendererFactory);
      
      public function RoomSpriteRendererLib()
      {
         super();
      }
   }
}

