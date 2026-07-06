package _SafePkg_2992
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2991
   {
      
      public static var _SafeStr_10175:int = 0;
      
      public static var _SafeStr_8608:int = 1;
      
      public static var _SafeStr_10290:int = 2;
      
      private var _SafeStr_7852:Number;
      
      private var _SafeStr_7426:String;
      
      private var _SafeStr_8874:String;
      
      private var _SafeStr_9511:Boolean;
      
      private var _SafeStr_10011:String;
      
      private var _SafeStr_9662:String;
      
      private var _SafeStr_8920:int;
      
      private var _SafeStr_7854:int;
      
      private var _status:int;
      
      private var _SafeStr_7981:int;
      
      private var _SafeStr_7817:Date;
      
      private var _SafeStr_6994:Vector.<_SafeCls_4416>;
      
      public function _SafeCls_2991(param1:IMessageDataWrapper)
      {
         var _loc2_:int = 0;
         _SafeStr_7817 = new Date();
         super();
         _SafeStr_7852 = param1.readLong();
         _SafeStr_7426 = param1.readString();
         _SafeStr_8874 = param1.readString();
         _SafeStr_9511 = param1.readBoolean();
         _SafeStr_10011 = param1.readString();
         _SafeStr_9662 = param1.readString();
         _SafeStr_8920 = param1.readInteger();
         _SafeStr_7854 = param1.readInteger();
         _status = param1.readByte();
         _SafeStr_7981 = param1.readInteger();
         _SafeStr_6994 = new Vector.<_SafeCls_4416>();
         var _loc3_:int = param1.readInteger();
         _loc2_ = 0;
         while(_loc2_ < _loc3_)
         {
            _SafeStr_6994.push(new _SafeCls_4416(param1));
            _loc2_ += 1;
         }
      }
      
      public function get taskId() : Number
      {
         return _SafeStr_7852;
      }
      
      public function get taskCode() : String
      {
         return _SafeStr_7426;
      }
      
      public function get questTypeCode() : String
      {
         return _SafeStr_8874;
      }
      
      public function get isBonus() : Boolean
      {
         return _SafeStr_9511;
      }
      
      public function get imageVersion() : String
      {
         return _SafeStr_10011;
      }
      
      public function get catalogName() : String
      {
         return _SafeStr_9662;
      }
      
      public function get requiredRepeats() : int
      {
         return _SafeStr_8920;
      }
      
      public function get repeats() : int
      {
         return _SafeStr_7854;
      }
      
      public function get status() : int
      {
         return _status;
      }
      
      public function get secondsLeft() : int
      {
         if(_SafeStr_7981 <= 0)
         {
            return 0;
         }
         var _loc1_:Date = new Date();
         var _loc2_:int = (_loc1_.getTime() - _SafeStr_7817.getTime()) / 1000;
         return _SafeStr_7981 - _loc2_;
      }
      
      public function get isExpired() : Boolean
      {
         return _SafeStr_7981 < 0 && _status != _SafeStr_10175;
      }
      
      public function get rewards() : Vector.<_SafeCls_4416>
      {
         return _SafeStr_6994;
      }
      
      public function set repeats(param1:int) : void
      {
         _SafeStr_7854 = param1;
      }
      
      public function set status(param1:int) : void
      {
         _status = param1;
      }
      
      public function get nameLocalizationKey() : String
      {
         return "dailytask." + _SafeStr_7426 + ".name";
      }
      
      public function get descriptionLocalizationKey() : String
      {
         return "dailytask." + _SafeStr_7426 + ".desc";
      }
      
      public function get hintLocalizationKey() : String
      {
         return "dailytask." + _SafeStr_7426 + ".hint";
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2991 = "_-Eb"
 * @identifier _SafeCls_4416 = "_-Gt"
 * @identifier _SafePkg_2992 = "_-pM"
 * @identifier _SafeStr_6994 = "_-2r"
 * @identifier _SafeStr_7426 = "_-01J"
 * @identifier _SafeStr_7817 = "_-G1C"
 * @identifier _SafeStr_7852 = "_-M2N"
 * @identifier _SafeStr_7854 = "_-jm"
 * @identifier _SafeStr_7981 = "_-4u"
 * @identifier _SafeStr_8608 = "_-P2w"
 * @identifier _SafeStr_8874 = "_-Y1P"
 * @identifier _SafeStr_8920 = "_-P1s"
 * @identifier _SafeStr_9511 = "_-42G"
 * @identifier _SafeStr_9662 = "_-lN"
 * @identifier _SafeStr_10011 = "_-JP"
 * @identifier _SafeStr_10175 = "_-Uo"
 * @identifier _SafeStr_10290 = "_-L2h"
 */
