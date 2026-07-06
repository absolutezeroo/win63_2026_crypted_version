package _SafePkg_3314
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   import flash.utils.Dictionary;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3313 implements IMessageParser
   {
      
      public static const _SafeStr_11347:int = 0;
      
      public static const _SafeStr_10930:int = 1;
      
      public static const _SafeStr_10862:int = 2;
      
      public static const _SafeStr_11535:int = 3;
      
      public static const _SafeStr_10573:int = 4;
      
      public static const _SafeStr_11579:int = 5;
      
      public static const _SafeStr_11215:int = 6;
      
      private var _SafeStr_7847:int;
      
      private var _goalCode:String;
      
      private var _SafeStr_5699:int;
      
      private var _SafeStr_7502:Array;
      
      private var _SafeStr_7392:Dictionary;
      
      public function _SafeCls_3313()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_7502 = null;
         _SafeStr_7392 = null;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         var _loc2_:int = 0;
         _SafeStr_7847 = param1.readInteger();
         _goalCode = param1.readString();
         _SafeStr_5699 = param1.readInteger();
         _SafeStr_7502 = [];
         var _loc3_:int = param1.readInteger();
         _loc2_ = 0;
         while(_loc2_ < _loc3_)
         {
            _SafeStr_7502.push(param1.readString());
            _loc2_++;
         }
         _SafeStr_7392 = new Dictionary();
         _loc3_ = param1.readInteger();
         _loc2_ = 0;
         while(_loc2_ < _loc3_)
         {
            _SafeStr_7392[param1.readString()] = "";
            _loc2_++;
         }
         return true;
      }
      
      public function get goalId() : int
      {
         return _SafeStr_7847;
      }
      
      public function get goalCode() : String
      {
         return _goalCode;
      }
      
      public function get result() : int
      {
         return _SafeStr_5699;
      }
      
      public function get requiredFurnis() : Array
      {
         return _SafeStr_7502;
      }
      
      public function isMissing(param1:String) : Boolean
      {
         return _SafeStr_7392[param1] != null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3313 = "_-mh"
 * @identifier _SafePkg_3314 = "_-y1m"
 * @identifier _SafeStr_5699 = "_-52C"
 * @identifier _SafeStr_7392 = "_-M2Y"
 * @identifier _SafeStr_7502 = "_-et"
 * @identifier _SafeStr_7847 = "_-Dh"
 * @identifier _SafeStr_10573 = "_-e1J"
 * @identifier _SafeStr_10862 = "_-E2E"
 * @identifier _SafeStr_10930 = "_-92K"
 * @identifier _SafeStr_11215 = "_-j1q"
 * @identifier _SafeStr_11347 = "_-622"
 * @identifier _SafeStr_11535 = "_-g13"
 * @identifier _SafeStr_11579 = "_-1O"
 */
