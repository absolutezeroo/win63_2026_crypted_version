package
{
   import com.sulake.bootstrap.HabboCommunicationManagerBootstrap;
   import com.sulake.iid.IIDHabboCommunicationManager;
   import mx.core.SimpleApplication;
   
   [SecureSWF(rename="false")]
   public class HabboCommunicationCom extends SimpleApplication
   {
      
      public static var requiredClasses:Array = new Array(HabboCommunicationManagerBootstrap,IIDHabboCommunicationManager);
      
      public static var manifest:Class = _SafeCls_1144;
      
      public function HabboCommunicationCom()
      {
         super();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1144 = "manifest_xml$fd36748fb6e52530daca7974eb79887c-342313236"
 */
