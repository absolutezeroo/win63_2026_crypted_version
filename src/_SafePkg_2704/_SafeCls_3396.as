package _SafePkg_2704
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3396 implements IMessageParser
   {
      
      private var _SafeStr_4872:int = -1;
      
      private var _startMessage:String = "";
      
      private var _endMessage:String = "";
      
      private var _SafeStr_7436:int = 0;
      
      private var _questionArray:Array = null;
      
      private var _SafeStr_7681:Boolean = false;
      
      public function _SafeCls_3396()
      {
         super();
      }
      
      public function get id() : int
      {
         return _SafeStr_4872;
      }
      
      public function get startMessage() : String
      {
         return _startMessage;
      }
      
      public function get endMessage() : String
      {
         return _endMessage;
      }
      
      public function get numQuestions() : int
      {
         return _SafeStr_7436;
      }
      
      public function get questionArray() : Array
      {
         return _questionArray;
      }
      
      public function get npsPoll() : Boolean
      {
         return _SafeStr_7681;
      }
      
      public function flush() : Boolean
      {
         _SafeStr_4872 = -1;
         _startMessage = "";
         _endMessage = "";
         _SafeStr_7436 = 0;
         _questionArray = null;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         var _loc2_:int = 0;
         var _loc4_:_SafeCls_4294 = null;
         var _loc5_:int = 0;
         var _loc3_:int = 0;
         _SafeStr_4872 = param1.readInteger();
         _startMessage = param1.readString();
         _endMessage = param1.readString();
         _SafeStr_7436 = param1.readInteger();
         _questionArray = [];
         _loc2_ = 0;
         while(_loc2_ < _SafeStr_7436)
         {
            _loc4_ = parseQuestion(param1);
            _loc5_ = param1.readInteger();
            _loc3_ = 0;
            while(_loc3_ < _loc5_)
            {
               _loc4_.children.push(parseQuestion(param1));
               _loc3_++;
            }
            _questionArray.push(_loc4_);
            _loc2_++;
         }
         _SafeStr_7681 = param1.readBoolean();
         return true;
      }
      
      private function parseQuestion(param1:IMessageDataWrapper) : _SafeCls_4294
      {
         var _loc2_:int = 0;
         var _loc3_:_SafeCls_4294 = new _SafeCls_4294();
         _loc3_.questionId = param1.readInteger();
         _loc3_.sortOrder = param1.readInteger();
         _loc3_.questionType = param1.readInteger();
         _loc3_.questionText = param1.readString();
         _loc3_.questionCategory = param1.readInteger();
         _loc3_.questionAnswerType = param1.readInteger();
         _loc3_.questionAnswerCount = param1.readInteger();
         if(_loc3_.questionType == 1 || _loc3_.questionType == 2)
         {
            _loc2_ = 0;
            while(_loc2_ < _loc3_.questionAnswerCount)
            {
               _loc3_.questionChoices.push(new _SafeCls_4101(param1.readString(),param1.readString(),param1.readInteger()));
               _loc2_++;
            }
         }
         return _loc3_;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3396 = "_-AB"
 * @identifier _SafeCls_4101 = "_-818"
 * @identifier _SafeCls_4294 = "_-41T"
 * @identifier _SafePkg_2704 = "_-92P"
 * @identifier _SafeStr_4872 = "_-fR"
 * @identifier _SafeStr_7436 = "_-C2k"
 * @identifier _SafeStr_7681 = "_-r1I"
 */
