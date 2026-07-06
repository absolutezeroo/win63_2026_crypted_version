package _SafePkg_2056
{
   import _SafePkg_1753._SafeCls_1993;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2055 implements IMessageParser
   {
      
      private var _callForHelpCategories:Vector.<_SafeCls_1993>;
      
      private var _disposed:Boolean;
      
      public function _SafeCls_2055()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         if(_disposed)
         {
            return true;
         }
         _disposed = true;
         for each(var _loc1_ in _callForHelpCategories)
         {
            _loc1_.dispose();
         }
         _callForHelpCategories = null;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         var _loc3_:int = 0;
         _callForHelpCategories = new Vector.<_SafeCls_1993>();
         var _loc2_:int = param1.readInteger();
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _callForHelpCategories.push(new _SafeCls_1993(param1));
            _loc3_++;
         }
         return true;
      }
      
      public function get callForHelpCategories() : Vector.<_SafeCls_1993>
      {
         return _callForHelpCategories;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1993 = "_-TN"
 * @identifier _SafeCls_2055 = "_-Fm"
 * @identifier _SafePkg_1753 = "_-v1X"
 * @identifier _SafePkg_2056 = "_-b11"
 */
