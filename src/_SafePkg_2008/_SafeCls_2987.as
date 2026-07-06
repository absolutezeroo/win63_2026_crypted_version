package _SafePkg_2008
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.runtime._SafeCls_47;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2987 implements _SafeCls_47
   {
      
      private var _SafeStr_5531:int;
      
      private var _SafeStr_5690:int;
      
      private var _SafeStr_4940:Array;
      
      private var _disposed:Boolean;
      
      public function _SafeCls_2987(param1:IMessageDataWrapper)
      {
         var _loc4_:int = 0;
         var _loc3_:_SafeCls_4419 = null;
         _SafeStr_4940 = [];
         super();
         if(param1 == null)
         {
            return;
         }
         _SafeStr_5531 = param1.readInteger();
         _SafeStr_5690 = param1.readInteger();
         var _loc2_:int = param1.readInteger();
         _loc4_ = 0;
         while(_loc4_ < _loc2_)
         {
            _loc3_ = new _SafeCls_4419();
            _loc3_.pos = param1.readInteger();
            _loc3_.imgId = param1.readInteger();
            _SafeStr_4940.push(_loc3_);
            _loc4_++;
         }
         if(_SafeStr_5531 == 0)
         {
            setDefaults();
         }
      }
      
      public function setDefaults() : void
      {
         _SafeStr_5531 = 1;
         _SafeStr_5690 = 0;
         var _loc1_:_SafeCls_4419 = new _SafeCls_4419();
         _loc1_.pos = 4;
         _loc1_.imgId = 1;
         _SafeStr_4940.push(_loc1_);
      }
      
      public function getCopy() : _SafeCls_2987
      {
         var _loc1_:_SafeCls_2987 = new _SafeCls_2987(null);
         _loc1_._SafeStr_5531 = this._SafeStr_5531;
         _loc1_._SafeStr_5690 = this._SafeStr_5690;
         for each(var _loc2_ in _SafeStr_4940)
         {
            _loc1_._SafeStr_4940.push(_loc2_.getCopy());
         }
         return _loc1_;
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         _disposed = true;
         this._SafeStr_4940 = null;
      }
      
      public function getAsString() : String
      {
         var _loc1_:String = _SafeStr_5690 + ";";
         _loc1_ += _SafeStr_5531 + ";";
         for each(var _loc2_ in _SafeStr_4940)
         {
            _loc1_ += _loc2_.imgId + "," + _loc2_.pos + ";";
         }
         return _loc1_;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function get bgImgId() : int
      {
         return _SafeStr_5531;
      }
      
      public function get frontImgId() : int
      {
         return _SafeStr_5690;
      }
      
      public function get objects() : Array
      {
         return _SafeStr_4940;
      }
      
      public function set bgImgId(param1:int) : void
      {
         _SafeStr_5531 = param1;
      }
      
      public function set frontImgId(param1:int) : void
      {
         _SafeStr_5690 = param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_2987 = "_-z6"
 * @identifier _SafeCls_4419 = "_-s9"
 * @identifier _SafePkg_2008 = "_-G2K"
 * @identifier _SafeStr_4940 = "_-vS"
 * @identifier _SafeStr_5531 = "_-Q2B"
 * @identifier _SafeStr_5690 = "_-Q26"
 */
