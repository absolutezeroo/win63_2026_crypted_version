package _SafePkg_2064
{
   import _SafePkg_2008._SafeCls_3308;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2986 implements IMessageParser
   {
      
      private var _nodes:Array;
      
      public function _SafeCls_2986()
      {
         super();
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         var _loc2_:int = 0;
         _nodes = [];
         var _loc3_:int = param1.readInteger();
         _loc2_ = 0;
         while(_loc2_ < _loc3_)
         {
            _nodes.push(new _SafeCls_3308(param1));
            _loc2_++;
         }
         return true;
      }
      
      public function flush() : Boolean
      {
         _nodes = null;
         return true;
      }
      
      public function get nodes() : Array
      {
         return _nodes;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2986 = "_-Z2T"
 * @identifier _SafeCls_3308 = "_-P2p"
 * @identifier _SafePkg_2008 = "_-G2K"
 * @identifier _SafePkg_2064 = "_-d6"
 */
