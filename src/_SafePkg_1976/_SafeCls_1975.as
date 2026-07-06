package _SafePkg_1976
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1975
   {
      
      private var _campaignCode:String;
      
      private var _SafeStr_8736:int;
      
      private var _SafeStr_8600:int;
      
      private var _SafeStr_7308:int;
      
      private var _SafeStr_4872:int;
      
      private var _SafeStr_8051:Boolean;
      
      private var _SafeStr_4778:String;
      
      private var _SafeStr_10011:String;
      
      private var _SafeStr_9692:int;
      
      private var _SafeStr_8543:String;
      
      private var _SafeStr_8359:int;
      
      private var _SafeStr_7848:int;
      
      private var _SafeStr_8509:int;
      
      private var _SafeStr_9418:int;
      
      private var _catalogPageName:String;
      
      private var _chainCode:String;
      
      private var _SafeStr_9974:Boolean;
      
      private var _SafeStr_8138:Boolean;
      
      private var _SafeStr_7981:int;
      
      private var _SafeStr_7817:Date = new Date();
      
      public function _SafeCls_1975(param1:IMessageDataWrapper)
      {
         super();
         _campaignCode = param1.readString();
         _SafeStr_8736 = param1.readInteger();
         _SafeStr_8600 = param1.readInteger();
         _SafeStr_7308 = param1.readInteger();
         _SafeStr_4872 = param1.readInteger();
         _SafeStr_8051 = param1.readBoolean();
         _SafeStr_4778 = param1.readString();
         _SafeStr_10011 = param1.readString();
         _SafeStr_9692 = param1.readInteger();
         _SafeStr_8543 = param1.readString();
         _SafeStr_8359 = param1.readInteger();
         _SafeStr_7848 = param1.readInteger();
         _SafeStr_9418 = param1.readInteger();
         _catalogPageName = param1.readString();
         _chainCode = param1.readString();
         _SafeStr_9974 = param1.readBoolean();
         _SafeStr_8138 = param1.readBoolean();
         if(_SafeStr_8138)
         {
            _SafeStr_7981 = param1.readInteger();
         }
      }
      
      public static function getCampaignLocalizationKeyForCode(param1:String) : String
      {
         return "quests." + param1;
      }
      
      public function get campaignCode() : String
      {
         return _campaignCode;
      }
      
      public function get localizationCode() : String
      {
         return _SafeStr_8543;
      }
      
      public function get completedQuestsInCampaign() : int
      {
         return _SafeStr_8736;
      }
      
      public function get questCountInCampaign() : int
      {
         return _SafeStr_8600;
      }
      
      public function get activityPointType() : int
      {
         return _SafeStr_7308;
      }
      
      public function get accepted() : Boolean
      {
         return _SafeStr_8051;
      }
      
      public function get id() : int
      {
         return _SafeStr_4872;
      }
      
      public function get type() : String
      {
         return _SafeStr_4778;
      }
      
      public function get imageVersion() : String
      {
         return _SafeStr_10011;
      }
      
      public function get rewardCurrencyAmount() : int
      {
         return _SafeStr_9692;
      }
      
      public function get completedSteps() : int
      {
         return _SafeStr_8359;
      }
      
      public function get totalSteps() : int
      {
         return _SafeStr_7848;
      }
      
      public function get isCompleted() : Boolean
      {
         return _SafeStr_8359 == _SafeStr_7848;
      }
      
      public function get waitPeriodSeconds() : int
      {
         if(_SafeStr_8509 < 1)
         {
            return 0;
         }
         var _loc1_:Date = new Date();
         var _loc2_:int = _loc1_.getTime() - _SafeStr_7817.getTime();
         return int(Math.max(0,_SafeStr_8509 - Math.floor(_loc2_ / 1000)));
      }
      
      public function get isSeasonal() : Boolean
      {
         return _SafeStr_8138;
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
      
      public function getCampaignLocalizationKey() : String
      {
         return getCampaignLocalizationKeyForCode(campaignCode);
      }
      
      public function getQuestLocalizationKey() : String
      {
         return this.getCampaignLocalizationKey() + "." + _SafeStr_8543;
      }
      
      public function get completedCampaign() : Boolean
      {
         return _SafeStr_4872 < 1;
      }
      
      public function set id(param1:int) : void
      {
         _SafeStr_4872 = param1;
      }
      
      public function set accepted(param1:Boolean) : void
      {
         _SafeStr_8051 = param1;
      }
      
      public function get lastQuestInCampaign() : Boolean
      {
         return _SafeStr_8736 >= _SafeStr_8600;
      }
      
      public function get receiveTime() : Date
      {
         return _SafeStr_7817;
      }
      
      public function set waitPeriodSeconds(param1:int) : void
      {
         _SafeStr_8509 = param1;
      }
      
      public function get sortOrder() : int
      {
         return _SafeStr_9418;
      }
      
      public function get catalogPageName() : String
      {
         return _catalogPageName;
      }
      
      public function get chainCode() : String
      {
         return _chainCode;
      }
      
      public function get campaignChainCode() : String
      {
         if(_SafeStr_8138)
         {
            return _campaignCode + "." + _chainCode;
         }
         return _campaignCode;
      }
      
      public function get easy() : Boolean
      {
         return _SafeStr_9974;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1975 = "_-U1x"
 * @identifier _SafePkg_1976 = "_-E5"
 * @identifier _SafeStr_4778 = "_-Z2q"
 * @identifier _SafeStr_4872 = "_-fR"
 * @identifier _SafeStr_7308 = "_-PJ"
 * @identifier _SafeStr_7817 = "_-G1C"
 * @identifier _SafeStr_7848 = "_-Te"
 * @identifier _SafeStr_7981 = "_-4u"
 * @identifier _SafeStr_8051 = "_-T2w"
 * @identifier _SafeStr_8138 = "_-D2r"
 * @identifier _SafeStr_8359 = "_-oB"
 * @identifier _SafeStr_8509 = "_-dP"
 * @identifier _SafeStr_8543 = "_-R"
 * @identifier _SafeStr_8600 = "_-IF"
 * @identifier _SafeStr_8736 = "_-01b"
 * @identifier _SafeStr_9418 = "_-n1Z"
 * @identifier _SafeStr_9692 = "_-E2K"
 * @identifier _SafeStr_9974 = "_-R15"
 * @identifier _SafeStr_10011 = "_-JP"
 */
