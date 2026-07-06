package
{
   import com.sulake.bootstrap.CoreCommunicationManagerBootstrap;
   import com.sulake.iid.IIDCoreCommunicationManager;
   import mx.core.SimpleApplication;
   
   [SecureSWF(rename="false")]
   public class CoreCommunicationFrameworkLib extends SimpleApplication
   {
      
      public static var manifest:Class = _SafeCls_1133;
      
      public static var requiredClasses:Array = new Array(CoreCommunicationManagerBootstrap,IIDCoreCommunicationManager);
      
      public function CoreCommunicationFrameworkLib()
      {
         super();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1133 = "manifest_xml$855c07b774fbbd9cd7a5a77349fa9890-2080369471"
 */
