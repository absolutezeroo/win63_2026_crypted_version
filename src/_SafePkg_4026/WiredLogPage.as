package _SafePkg_4026
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   public class WiredLogPage
   {
      
      private var _totalEntries:int;
      
      private var _SafeStr_4846:int;
      
      private var _amount:int;
      
      private var _SafeStr_5134:Vector.<WiredLogEntry>;
      
      private var _SafeStr_8350:int;
      
      private var _SafeStr_8242:int;
      
      private var _SafeStr_8035:String;
      
      public function WiredLogPage(param1:IMessageDataWrapper)
      {
         var _loc3_:* = undefined;
         super();
         _totalEntries = param1.readInteger();
         _SafeStr_4846 = param1.readInteger();
         _amount = param1.readInteger();
         _SafeStr_5134 = new Vector.<WiredLogEntry>();
         var _loc2_:int = param1.readInteger();
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _SafeStr_5134.push(new WiredLogEntry(param1));
            _loc3_++;
         }
         _SafeStr_8350 = -1;
         _SafeStr_8242 = -1;
         _SafeStr_8035 = null;
         if(param1.readBoolean())
         {
            _SafeStr_8350 = param1.readByte();
         }
         if(param1.readBoolean())
         {
            _SafeStr_8242 = param1.readByte();
         }
         if(param1.readBoolean())
         {
            _SafeStr_8035 = param1.readString();
         }
      }
      
      public function get totalEntries() : int
      {
         return _totalEntries;
      }
      
      public function get currentPage() : int
      {
         return _SafeStr_4846;
      }
      
      public function get amount() : int
      {
         return _amount;
      }
      
      public function get elements() : Vector.<WiredLogEntry>
      {
         return _SafeStr_5134;
      }
      
      public function get logLevelFilter() : int
      {
         return _SafeStr_8350;
      }
      
      public function get logSourceFilter() : int
      {
         return _SafeStr_8242;
      }
      
      public function get query() : String
      {
         return _SafeStr_8035;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafePkg_4026 = "_-Am"
 * @identifier _SafeStr_4846 = "_-x1z"
 * @identifier _SafeStr_5134 = "_-eB"
 * @identifier _SafeStr_8035 = "_-O1r"
 * @identifier _SafeStr_8242 = "_-jl"
 * @identifier _SafeStr_8350 = "_-B1r"
 */
