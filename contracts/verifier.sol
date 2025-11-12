// SPDX-License-Identifier: GPL-3.0
/*
    Copyright 2021 0KIMS association.

    This file is generated with [snarkJS](https://github.com/iden3/snarkjs).

    snarkJS is a free software: you can redistribute it and/or modify it
    under the terms of the GNU General Public License as published by
    the Free Software Foundation, either version 3 of the License, or
    (at your option) any later version.

    snarkJS is distributed in the hope that it will be useful, but WITHOUT
    ANY WARRANTY; without even the implied warranty of MERCHANTABILITY
    or FITNESS FOR A PARTICULAR PURPOSE. See the GNU General Public
    License for more details.

    You should have received a copy of the GNU General Public License
    along with snarkJS. If not, see <https://www.gnu.org/licenses/>.
*/

pragma solidity >=0.7.0 <0.9.0;

contract Groth16Verifier {
    // Scalar field size
    uint256 constant r    = 21888242871839275222246405745257275088548364400416034343698204186575808495617;
    // Base field size
    uint256 constant q   = 21888242871839275222246405745257275088696311157297823662689037894645226208583;

    // Verification Key data
    uint256 constant alphax  = 13972680112817833760121055032205672583635958476759781521437193862739303540499;
    uint256 constant alphay  = 2290327113165535129462118593563958081622812366209106539608982816535993086987;
    uint256 constant betax1  = 681034386002042090051880276776796880317871824003564149817546678260000486231;
    uint256 constant betax2  = 9960362510035759398016423538584337452601698326998118176433121774244794268432;
    uint256 constant betay1  = 15723324507296438569118848245566316570785282919479047268068285373643603931979;
    uint256 constant betay2  = 20818742319782432071694142766774299618757560742193114204443744744727622613842;
    uint256 constant gammax1 = 11559732032986387107991004021392285783925812861821192530917403151452391805634;
    uint256 constant gammax2 = 10857046999023057135944570762232829481370756359578518086990519993285655852781;
    uint256 constant gammay1 = 4082367875863433681332203403145435568316851327593401208105741076214120093531;
    uint256 constant gammay2 = 8495653923123431417604973247489272438418190587263600148770280649306958101930;
    uint256 constant deltax1 = 4334896576195455713462463752802542960388555967320240686761732050146210246153;
    uint256 constant deltax2 = 13068151015398064396773149338039255437241420868584089396357811388689750194238;
    uint256 constant deltay1 = 973732103179115454429075236262465250364624545703925985355170260913159425831;
    uint256 constant deltay2 = 1112567666950748754717545065445592691610066777945706341902353238347702812163;

    
    uint256 constant IC0x = 10240813528647023795648547631950955422156409180940293154209859833617088847316;
    uint256 constant IC0y = 21019346063639743192765016015581105794495622911613596842253757095544932717394;
    
    uint256 constant IC1x = 7903555749417070258574335943755334325796593202050485592737998083731003363086;
    uint256 constant IC1y = 14198655745916352921849768934491830814960537162084912244549908422310041909642;
    
    uint256 constant IC2x = 17319394390757536970720930360268291430122300834915680874116003837831922672281;
    uint256 constant IC2y = 7185104733758431770337816929178837001730066066836658107516628553554610900859;
    
    uint256 constant IC3x = 21654789504228846205318778041996632498206361662606392237406306927888068922270;
    uint256 constant IC3y = 13770691342319181584493792015354070659681543142296124935483975505532440438072;
    
    uint256 constant IC4x = 2373377720745180140416546859157206724469231619710981172185524350731129289752;
    uint256 constant IC4y = 808412816495631198106491697868039745912742316390175478690105358031956949874;
    
    uint256 constant IC5x = 356267520286629869887364405984242746114547808429264169074022510870502382855;
    uint256 constant IC5y = 21168087461027910430584957178049082733987593221911488761090228008951125292961;
    
    uint256 constant IC6x = 6490928776378515238567733965813613893761303734064961427337366076303238325123;
    uint256 constant IC6y = 15489604609261412154780021329316787452191943873049493130808646102791736207582;
    
    uint256 constant IC7x = 14940346193850538703359749884272053414732817055935314108249097908794251142140;
    uint256 constant IC7y = 3504482047324949468933779628550355597047170259076113313089780319446971269542;
    
    uint256 constant IC8x = 11838163487142926823405668500350390597754455890537263780641413582618403117047;
    uint256 constant IC8y = 7221836750916101542884738902701593732649569003963908149335051054446695337095;
    
    uint256 constant IC9x = 10338315175781162343208952985497844279804414922673178465625010890954048538611;
    uint256 constant IC9y = 14087779403650385510552317732302383210446798868192066333938543832499297256211;
    
    uint256 constant IC10x = 19099415537538791580495326232412324502574057425344463548605895217460942564358;
    uint256 constant IC10y = 3243610268490383142471534037514269850738174926471503576228080831114452527016;
    
    uint256 constant IC11x = 13095987080159828415961494862367769073712313130794414477111606945185217343681;
    uint256 constant IC11y = 5114578441323588939663715378559279051740109496628456409400325791311115774198;
    
    uint256 constant IC12x = 707738233630757936686923654784683898120989357282979100831825835039058893359;
    uint256 constant IC12y = 19171147501456682948646574463249811842799734004388949565192085211783933701296;
    
    uint256 constant IC13x = 4785653378121329905237824620948462196584778534109142994703937944097297300886;
    uint256 constant IC13y = 14122819941735420199190048279423010104068414917222362145163362693292903276442;
    
    uint256 constant IC14x = 4681252730858086043705148621237357836851058128122647872842251078804520609821;
    uint256 constant IC14y = 16837293035156129628942753403438949918854485915186281400398113397553510000924;
    
    uint256 constant IC15x = 16475198567234016152897573777607824430140832450058304234263845947384077172956;
    uint256 constant IC15y = 4387891231731276860605932226336885689145919384908527768539688075637505142961;
    
    uint256 constant IC16x = 18312020598817111257318563748350411752858182592886830494369032973090677482652;
    uint256 constant IC16y = 6205870505937040305780591539429375226543577515823853067026054133511232945604;
    
    uint256 constant IC17x = 13043271314054609572438625953649253072072924448716892808782277002142172170312;
    uint256 constant IC17y = 14100422891499574799237625929731719457579209173896920322242564378019186379815;
    
    uint256 constant IC18x = 14067699799174208697635007521365418643647335703307467732942797714445745629747;
    uint256 constant IC18y = 12853077038975839276125032142807920567509483943510068344496674793492775924310;
    
    uint256 constant IC19x = 11175130445531179085365893921399629499704580324624681518986029766625054843101;
    uint256 constant IC19y = 3955223392078017770047928649592630446778497399321807230978053157787577141893;
    
    uint256 constant IC20x = 12564722038508744072765588183609407933450387675948201448214722968052791484300;
    uint256 constant IC20y = 11890609052915554008982507370809811386396383673339930085515387119514643244010;
    
    uint256 constant IC21x = 4893952989537960552570598636376628732343278855303173413697732535343078780625;
    uint256 constant IC21y = 1169633436957731924839353909513593667380853168966371186511383277651562923394;
    
    uint256 constant IC22x = 13483104832942592721914606352963789321922739506068576634537917207286034135150;
    uint256 constant IC22y = 12743300291711576367546572829918090153359467546159421537501681251146200219194;
    
    uint256 constant IC23x = 20299843239261291729274652937585674271215551482943290508604757830519444136210;
    uint256 constant IC23y = 10410660235163614285932596013017019486006836290116281086422080156585806604243;
    
    uint256 constant IC24x = 6010134282937093029468070376896975983131636768659862029188646558925019288383;
    uint256 constant IC24y = 5537350914346699306972668151633502018225358316747795831071186841204569715021;
    
    uint256 constant IC25x = 11895086506583253475487291346230424705865493712968887063187610533533877082562;
    uint256 constant IC25y = 10117454864884357137952857778843104760707129184231642160206647114525904688231;
    
    uint256 constant IC26x = 7980017857113840832514584292604194350417921314654906202759916415595748560859;
    uint256 constant IC26y = 8399196609227640883234568616923380842692077001895197767124175166213562802615;
    
    uint256 constant IC27x = 6997018634725950907314276735267797937236099466233344432445062822823838585082;
    uint256 constant IC27y = 8197156976172777471659399497608162090697408074600077651177420961011031265034;
    
    uint256 constant IC28x = 11805681213684553343118005244331443520187324224235076887447446244264533968774;
    uint256 constant IC28y = 15601917378863083405392169673207028279532759792728592643138148456789588806183;
    
    uint256 constant IC29x = 8734871238486382964631228966363446308620644644272846922577921676367330045933;
    uint256 constant IC29y = 9037268722157877868763857402230713824446631769426541773572178592431886212670;
    
    uint256 constant IC30x = 18303440086924905505226769904444824529092356243756385678860342084125344705602;
    uint256 constant IC30y = 20785699492430114599784762250151121414097033251315525328560185950043124290909;
    
    uint256 constant IC31x = 5703503987951403190569192440707375716321700925222463436270320920889886647686;
    uint256 constant IC31y = 17149684532631816608007349783435792336108157071183982677387848944902258539641;
    
    uint256 constant IC32x = 1282484735632070125604892391906171758476410378192728055928368528500050348686;
    uint256 constant IC32y = 1916754318886456317026456219993059875934117300613501941354580907017317086802;
    
    uint256 constant IC33x = 13423682847824911681268843640529463321648095588466043259582578570542489950978;
    uint256 constant IC33y = 17092574700402072347602600475765879256194748223801446625711096721037550752300;
    
    uint256 constant IC34x = 19240388566481587785277280547932560186337919004431872069342722084701780780219;
    uint256 constant IC34y = 4421776839050364449725303087644053576231865786671662877573772607192425992597;
    
    uint256 constant IC35x = 10249982379405252707309079018108695508462206620009081290686656580017557403812;
    uint256 constant IC35y = 19718939740402162850685762390928784581618099449774493692047912914257928582092;
    
    uint256 constant IC36x = 4410182118939549542691044740102108996483028567496404722895263794379747469945;
    uint256 constant IC36y = 1667045347196647924277724037135970458346471271868540399779755642452139154360;
    
    uint256 constant IC37x = 3936667408988597825078451412761744887962854362822118558618638198629994793772;
    uint256 constant IC37y = 3673924177913446003840400010269017366921828064577461703227800421519908645328;
    
    uint256 constant IC38x = 21441850636689896485585822818955771281645263305191567412924302009289570695958;
    uint256 constant IC38y = 9894241503551726715363330080940897834569544705119425919687627530847619399999;
    
    uint256 constant IC39x = 19390418964829878177433571607117012950251614873204417951105832278541138630934;
    uint256 constant IC39y = 6860587342252176183835665434965501508849848363829654533133606146593064047495;
    
    uint256 constant IC40x = 13553552661918323326985234113866211818469590502090769572194193937513683486390;
    uint256 constant IC40y = 13989281016827450558044849436861003236902255104949996711472366570425592328982;
    
    uint256 constant IC41x = 11154980724168348486823478694855786636279111885040804232619360465255420404795;
    uint256 constant IC41y = 16675357985801062058299330355872285258585938261572313088115943878739774277583;
    
    uint256 constant IC42x = 5790083338905987218399246619814873230928243396659318427009769982678371954035;
    uint256 constant IC42y = 18560534521679978932342047109065370575966113333788474157487810716854714194923;
    
    uint256 constant IC43x = 8073198978304843067022142666238682309355135474956364109770429977577832327251;
    uint256 constant IC43y = 1949031018271373754249516349582560399285648668317955987933879261328559830345;
    
    uint256 constant IC44x = 10172069386482270216508796533406795720734326061381025798593253971317677549719;
    uint256 constant IC44y = 14006249283383714844549316753345387850941458085419480184702413529519568143861;
    
    uint256 constant IC45x = 15744527355485414570350631087871155899138378701469418892776424406409988598289;
    uint256 constant IC45y = 11165782020607035562553267060837505267132424084177388851663506885644176108400;
    
    uint256 constant IC46x = 1803999144416911582439391674094376933868502531639637515539676260145091453290;
    uint256 constant IC46y = 17249472257203964300372579802460814985730822088069232795705032098043756399669;
    
    uint256 constant IC47x = 20408243610508383202768785762291546823953602965650462202940712009161288625065;
    uint256 constant IC47y = 2098313719224374827913963170554252852830328035943728229397436220304785249160;
    
    uint256 constant IC48x = 16492780940072805190624445484311212611939826425327350612341463613954184410252;
    uint256 constant IC48y = 10485374172864784746968666653528520295303272244282429252692463176361290517913;
    
    uint256 constant IC49x = 7783626550671781995025830691839020801349237877467356726956715156994790976163;
    uint256 constant IC49y = 10597664334635898199981308312391463020230208962209489831500383817845225588029;
    
    uint256 constant IC50x = 6654820867996134645355649848389227055115697811317026924547970541935350333901;
    uint256 constant IC50y = 5015460984076732482068717472364885572599692517397684167403731131013765622370;
    
    uint256 constant IC51x = 11906900354985987373638662963649355966593600549082492675250758630782512161372;
    uint256 constant IC51y = 3808623449448636968561972742937659706468115731313937820064388621382058940904;
    
    uint256 constant IC52x = 17973571879004372760551837266732927036816269472171825753543238769628053720421;
    uint256 constant IC52y = 5534674638856354885676153256457844864880029117276114507506866111772643797249;
    
    uint256 constant IC53x = 16716304027177374345716247394172771038613688469081182243010920546044465295656;
    uint256 constant IC53y = 7431032863599613569015818942109312522657202750938712030020305642383463117215;
    
    uint256 constant IC54x = 5706650810466417777477727946357757987961446809977911373025361778474709563115;
    uint256 constant IC54y = 18304460170145495827977522737849882663565764161579746948585724060592415520584;
    
    uint256 constant IC55x = 3091945081422476541106053864863298631754862051182052096064636929833243647603;
    uint256 constant IC55y = 8973514050998817062400072427095952115241889118904366883085027387315082497463;
    
    uint256 constant IC56x = 1956185387684304094796450653058179730148059463023369899740071939167823550323;
    uint256 constant IC56y = 14688222660533723432656909876549765906907149238129527471970177661276327991753;
    
    uint256 constant IC57x = 11908987767869955465878867936503087098996214317556159287746145138412988940135;
    uint256 constant IC57y = 9821181407434187748186794028489775620058776170505813806474542707613787810774;
    
    uint256 constant IC58x = 17204806397724143940574137657087909676203815839814039337873232102592800385639;
    uint256 constant IC58y = 20431280711857501793448614797783490839890190699753524324923328128351650218659;
    
    uint256 constant IC59x = 8388269664169378929849030972828001411903557019998272043444271780319364529509;
    uint256 constant IC59y = 10500026595140679956242867237578504724319701675695479587166969350742491784033;
    
    uint256 constant IC60x = 4193153677918272457861899841893067034569378605820438910467402661168629704411;
    uint256 constant IC60y = 1292672968166201492079823678306711920170501571964698907624329164076624500183;
    
    uint256 constant IC61x = 15759110085173715451233299131618327043273228893035060355375866159491338302371;
    uint256 constant IC61y = 10340004952688824148647197430001803552133842740368096580056704960026257857021;
    
    uint256 constant IC62x = 18641223299082784049511540363333292218482124263697017220422403644407362552895;
    uint256 constant IC62y = 10477969768331086181807370979084403054864561324043244264048259053409417948388;
    
    uint256 constant IC63x = 7365370348473851814662340734967521965049756406481797158989517709078566869569;
    uint256 constant IC63y = 13831203158550248833473490979058871683460599372341343758431362189022890813721;
    
    uint256 constant IC64x = 9676813158578406397403124396628027341003459278453904508623818178338341817558;
    uint256 constant IC64y = 18165911462123104964626578594624738371333051791963667423690560761977315344603;
    
    uint256 constant IC65x = 2280076560698724245510803163805451541052056071626086420818967078414624634784;
    uint256 constant IC65y = 3117502498154079237798931570253396502880216888721555945695404851051227448605;
    
    uint256 constant IC66x = 17320083452161368433549314076320269166528351862761630454209453836406869965872;
    uint256 constant IC66y = 14426559325628264438716993348431647806197395952181211807829485088552863601425;
    
    uint256 constant IC67x = 17541057996832416121515893955285888346637428438098780033368677963963254824485;
    uint256 constant IC67y = 3328443929625899316368251473975848720733727768865653282304282349983815109792;
    
    uint256 constant IC68x = 5095661676712993003755420498650950761836376272775171261057128396745037796176;
    uint256 constant IC68y = 16671869042216015408247614004955601358185254888170978257316354933645244848598;
    
    uint256 constant IC69x = 8857090944532158938820871895486016956719166354963810587598632795838950300470;
    uint256 constant IC69y = 8766666433548161601451698162938517383327825921386340288758174824956900312168;
    
    uint256 constant IC70x = 11682645101717670710848205769642997476993982332879814499063485281227254303841;
    uint256 constant IC70y = 18557375313206940249556728277544878558926952103907425450525797436927937083286;
    
    uint256 constant IC71x = 2749173643976472782703359407805798394763236849621199550346554566417598684729;
    uint256 constant IC71y = 18788322539586849543163937281375376218924749466378168665876214855735692302582;
    
    uint256 constant IC72x = 2894663556213963634466390795825195845594715906006394978598268387984031233053;
    uint256 constant IC72y = 10168178199264802548958965750956316724109656053510552366693449730226553472648;
    
    uint256 constant IC73x = 14894751600070925889611526969586284196567874348235407038808252344304768651356;
    uint256 constant IC73y = 16741370118754691727659052711063383122201199896388627021146586528117760602802;
    
    uint256 constant IC74x = 11344098831756679511603007840329500525035520624438743600168092562472631110713;
    uint256 constant IC74y = 5759494464888170597560548151577602511035460677093384081951367035331565504612;
    
    uint256 constant IC75x = 15370712575900707269027564872166681026671407718546796842210567611790603639700;
    uint256 constant IC75y = 15084543393593459529252956185772744150117618819065920150847003091755976773349;
    
    uint256 constant IC76x = 11351477023467861931877790854454548379258781875138301884310489671744006730710;
    uint256 constant IC76y = 17254980242608213508092016135521798102620399068052174630459649787337825821014;
    
    uint256 constant IC77x = 3900083984152153456812890813914326965929273176292123024831984178388361538603;
    uint256 constant IC77y = 8198410638092486382529214425525721114598229220427051202492278271948411322051;
    
    uint256 constant IC78x = 12530788870101691960052751986147470713746514535842010666147258384847895383478;
    uint256 constant IC78y = 4354959284646646441451552066780574881311698539540867892926555776611671705745;
    
    uint256 constant IC79x = 5082576429778384429626864839978188953788290343814164457597751777724273457028;
    uint256 constant IC79y = 13290827456491895108561556607167994558018648403678326000545066349684915551500;
    
    uint256 constant IC80x = 6540036511505793314963912452474351648945197994323213427485955866111546136148;
    uint256 constant IC80y = 11171992321166867565081572190729596223551639500496196139446101232579329004520;
    
    uint256 constant IC81x = 15812742250571583212608402377690093391158195519674705528065622247005715683575;
    uint256 constant IC81y = 17987638311497884818072866670033225775397120397139675373662013004114087279174;
    
    uint256 constant IC82x = 3534964474748920606286259078594306229410443614404704508313508175454006290722;
    uint256 constant IC82y = 2494265002706186206732442363824139992439722344057894031407651683534097091684;
    
 
    // Memory data
    uint16 constant pVk = 0;
    uint16 constant pPairing = 128;

    uint16 constant pLastMem = 896;

    function verifyProof(uint[2] calldata _pA, uint[2][2] calldata _pB, uint[2] calldata _pC, uint[82] calldata _pubSignals) public view returns (bool) {
        assembly {
            function checkField(v) {
                if iszero(lt(v, r)) {
                    mstore(0, 0)
                    return(0, 0x20)
                }
            }
            
            // G1 function to multiply a G1 value(x,y) to value in an address
            function g1_mulAccC(pR, x, y, s) {
                let success
                let mIn := mload(0x40)
                mstore(mIn, x)
                mstore(add(mIn, 32), y)
                mstore(add(mIn, 64), s)

                success := staticcall(sub(gas(), 2000), 7, mIn, 96, mIn, 64)

                if iszero(success) {
                    mstore(0, 0)
                    return(0, 0x20)
                }

                mstore(add(mIn, 64), mload(pR))
                mstore(add(mIn, 96), mload(add(pR, 32)))

                success := staticcall(sub(gas(), 2000), 6, mIn, 128, pR, 64)

                if iszero(success) {
                    mstore(0, 0)
                    return(0, 0x20)
                }
            }

            function checkPairing(pA, pB, pC, pubSignals, pMem) -> isOk {
                let _pPairing := add(pMem, pPairing)
                let _pVk := add(pMem, pVk)

                mstore(_pVk, IC0x)
                mstore(add(_pVk, 32), IC0y)

                // Compute the linear combination vk_x
                
                g1_mulAccC(_pVk, IC1x, IC1y, calldataload(add(pubSignals, 0)))
                
                g1_mulAccC(_pVk, IC2x, IC2y, calldataload(add(pubSignals, 32)))
                
                g1_mulAccC(_pVk, IC3x, IC3y, calldataload(add(pubSignals, 64)))
                
                g1_mulAccC(_pVk, IC4x, IC4y, calldataload(add(pubSignals, 96)))
                
                g1_mulAccC(_pVk, IC5x, IC5y, calldataload(add(pubSignals, 128)))
                
                g1_mulAccC(_pVk, IC6x, IC6y, calldataload(add(pubSignals, 160)))
                
                g1_mulAccC(_pVk, IC7x, IC7y, calldataload(add(pubSignals, 192)))
                
                g1_mulAccC(_pVk, IC8x, IC8y, calldataload(add(pubSignals, 224)))
                
                g1_mulAccC(_pVk, IC9x, IC9y, calldataload(add(pubSignals, 256)))
                
                g1_mulAccC(_pVk, IC10x, IC10y, calldataload(add(pubSignals, 288)))
                
                g1_mulAccC(_pVk, IC11x, IC11y, calldataload(add(pubSignals, 320)))
                
                g1_mulAccC(_pVk, IC12x, IC12y, calldataload(add(pubSignals, 352)))
                
                g1_mulAccC(_pVk, IC13x, IC13y, calldataload(add(pubSignals, 384)))
                
                g1_mulAccC(_pVk, IC14x, IC14y, calldataload(add(pubSignals, 416)))
                
                g1_mulAccC(_pVk, IC15x, IC15y, calldataload(add(pubSignals, 448)))
                
                g1_mulAccC(_pVk, IC16x, IC16y, calldataload(add(pubSignals, 480)))
                
                g1_mulAccC(_pVk, IC17x, IC17y, calldataload(add(pubSignals, 512)))
                
                g1_mulAccC(_pVk, IC18x, IC18y, calldataload(add(pubSignals, 544)))
                
                g1_mulAccC(_pVk, IC19x, IC19y, calldataload(add(pubSignals, 576)))
                
                g1_mulAccC(_pVk, IC20x, IC20y, calldataload(add(pubSignals, 608)))
                
                g1_mulAccC(_pVk, IC21x, IC21y, calldataload(add(pubSignals, 640)))
                
                g1_mulAccC(_pVk, IC22x, IC22y, calldataload(add(pubSignals, 672)))
                
                g1_mulAccC(_pVk, IC23x, IC23y, calldataload(add(pubSignals, 704)))
                
                g1_mulAccC(_pVk, IC24x, IC24y, calldataload(add(pubSignals, 736)))
                
                g1_mulAccC(_pVk, IC25x, IC25y, calldataload(add(pubSignals, 768)))
                
                g1_mulAccC(_pVk, IC26x, IC26y, calldataload(add(pubSignals, 800)))
                
                g1_mulAccC(_pVk, IC27x, IC27y, calldataload(add(pubSignals, 832)))
                
                g1_mulAccC(_pVk, IC28x, IC28y, calldataload(add(pubSignals, 864)))
                
                g1_mulAccC(_pVk, IC29x, IC29y, calldataload(add(pubSignals, 896)))
                
                g1_mulAccC(_pVk, IC30x, IC30y, calldataload(add(pubSignals, 928)))
                
                g1_mulAccC(_pVk, IC31x, IC31y, calldataload(add(pubSignals, 960)))
                
                g1_mulAccC(_pVk, IC32x, IC32y, calldataload(add(pubSignals, 992)))
                
                g1_mulAccC(_pVk, IC33x, IC33y, calldataload(add(pubSignals, 1024)))
                
                g1_mulAccC(_pVk, IC34x, IC34y, calldataload(add(pubSignals, 1056)))
                
                g1_mulAccC(_pVk, IC35x, IC35y, calldataload(add(pubSignals, 1088)))
                
                g1_mulAccC(_pVk, IC36x, IC36y, calldataload(add(pubSignals, 1120)))
                
                g1_mulAccC(_pVk, IC37x, IC37y, calldataload(add(pubSignals, 1152)))
                
                g1_mulAccC(_pVk, IC38x, IC38y, calldataload(add(pubSignals, 1184)))
                
                g1_mulAccC(_pVk, IC39x, IC39y, calldataload(add(pubSignals, 1216)))
                
                g1_mulAccC(_pVk, IC40x, IC40y, calldataload(add(pubSignals, 1248)))
                
                g1_mulAccC(_pVk, IC41x, IC41y, calldataload(add(pubSignals, 1280)))
                
                g1_mulAccC(_pVk, IC42x, IC42y, calldataload(add(pubSignals, 1312)))
                
                g1_mulAccC(_pVk, IC43x, IC43y, calldataload(add(pubSignals, 1344)))
                
                g1_mulAccC(_pVk, IC44x, IC44y, calldataload(add(pubSignals, 1376)))
                
                g1_mulAccC(_pVk, IC45x, IC45y, calldataload(add(pubSignals, 1408)))
                
                g1_mulAccC(_pVk, IC46x, IC46y, calldataload(add(pubSignals, 1440)))
                
                g1_mulAccC(_pVk, IC47x, IC47y, calldataload(add(pubSignals, 1472)))
                
                g1_mulAccC(_pVk, IC48x, IC48y, calldataload(add(pubSignals, 1504)))
                
                g1_mulAccC(_pVk, IC49x, IC49y, calldataload(add(pubSignals, 1536)))
                
                g1_mulAccC(_pVk, IC50x, IC50y, calldataload(add(pubSignals, 1568)))
                
                g1_mulAccC(_pVk, IC51x, IC51y, calldataload(add(pubSignals, 1600)))
                
                g1_mulAccC(_pVk, IC52x, IC52y, calldataload(add(pubSignals, 1632)))
                
                g1_mulAccC(_pVk, IC53x, IC53y, calldataload(add(pubSignals, 1664)))
                
                g1_mulAccC(_pVk, IC54x, IC54y, calldataload(add(pubSignals, 1696)))
                
                g1_mulAccC(_pVk, IC55x, IC55y, calldataload(add(pubSignals, 1728)))
                
                g1_mulAccC(_pVk, IC56x, IC56y, calldataload(add(pubSignals, 1760)))
                
                g1_mulAccC(_pVk, IC57x, IC57y, calldataload(add(pubSignals, 1792)))
                
                g1_mulAccC(_pVk, IC58x, IC58y, calldataload(add(pubSignals, 1824)))
                
                g1_mulAccC(_pVk, IC59x, IC59y, calldataload(add(pubSignals, 1856)))
                
                g1_mulAccC(_pVk, IC60x, IC60y, calldataload(add(pubSignals, 1888)))
                
                g1_mulAccC(_pVk, IC61x, IC61y, calldataload(add(pubSignals, 1920)))
                
                g1_mulAccC(_pVk, IC62x, IC62y, calldataload(add(pubSignals, 1952)))
                
                g1_mulAccC(_pVk, IC63x, IC63y, calldataload(add(pubSignals, 1984)))
                
                g1_mulAccC(_pVk, IC64x, IC64y, calldataload(add(pubSignals, 2016)))
                
                g1_mulAccC(_pVk, IC65x, IC65y, calldataload(add(pubSignals, 2048)))
                
                g1_mulAccC(_pVk, IC66x, IC66y, calldataload(add(pubSignals, 2080)))
                
                g1_mulAccC(_pVk, IC67x, IC67y, calldataload(add(pubSignals, 2112)))
                
                g1_mulAccC(_pVk, IC68x, IC68y, calldataload(add(pubSignals, 2144)))
                
                g1_mulAccC(_pVk, IC69x, IC69y, calldataload(add(pubSignals, 2176)))
                
                g1_mulAccC(_pVk, IC70x, IC70y, calldataload(add(pubSignals, 2208)))
                
                g1_mulAccC(_pVk, IC71x, IC71y, calldataload(add(pubSignals, 2240)))
                
                g1_mulAccC(_pVk, IC72x, IC72y, calldataload(add(pubSignals, 2272)))
                
                g1_mulAccC(_pVk, IC73x, IC73y, calldataload(add(pubSignals, 2304)))
                
                g1_mulAccC(_pVk, IC74x, IC74y, calldataload(add(pubSignals, 2336)))
                
                g1_mulAccC(_pVk, IC75x, IC75y, calldataload(add(pubSignals, 2368)))
                
                g1_mulAccC(_pVk, IC76x, IC76y, calldataload(add(pubSignals, 2400)))
                
                g1_mulAccC(_pVk, IC77x, IC77y, calldataload(add(pubSignals, 2432)))
                
                g1_mulAccC(_pVk, IC78x, IC78y, calldataload(add(pubSignals, 2464)))
                
                g1_mulAccC(_pVk, IC79x, IC79y, calldataload(add(pubSignals, 2496)))
                
                g1_mulAccC(_pVk, IC80x, IC80y, calldataload(add(pubSignals, 2528)))
                
                g1_mulAccC(_pVk, IC81x, IC81y, calldataload(add(pubSignals, 2560)))
                
                g1_mulAccC(_pVk, IC82x, IC82y, calldataload(add(pubSignals, 2592)))
                

                // -A
                mstore(_pPairing, calldataload(pA))
                mstore(add(_pPairing, 32), mod(sub(q, calldataload(add(pA, 32))), q))

                // B
                mstore(add(_pPairing, 64), calldataload(pB))
                mstore(add(_pPairing, 96), calldataload(add(pB, 32)))
                mstore(add(_pPairing, 128), calldataload(add(pB, 64)))
                mstore(add(_pPairing, 160), calldataload(add(pB, 96)))

                // alpha1
                mstore(add(_pPairing, 192), alphax)
                mstore(add(_pPairing, 224), alphay)

                // beta2
                mstore(add(_pPairing, 256), betax1)
                mstore(add(_pPairing, 288), betax2)
                mstore(add(_pPairing, 320), betay1)
                mstore(add(_pPairing, 352), betay2)

                // vk_x
                mstore(add(_pPairing, 384), mload(add(pMem, pVk)))
                mstore(add(_pPairing, 416), mload(add(pMem, add(pVk, 32))))


                // gamma2
                mstore(add(_pPairing, 448), gammax1)
                mstore(add(_pPairing, 480), gammax2)
                mstore(add(_pPairing, 512), gammay1)
                mstore(add(_pPairing, 544), gammay2)

                // C
                mstore(add(_pPairing, 576), calldataload(pC))
                mstore(add(_pPairing, 608), calldataload(add(pC, 32)))

                // delta2
                mstore(add(_pPairing, 640), deltax1)
                mstore(add(_pPairing, 672), deltax2)
                mstore(add(_pPairing, 704), deltay1)
                mstore(add(_pPairing, 736), deltay2)


                let success := staticcall(sub(gas(), 2000), 8, _pPairing, 768, _pPairing, 0x20)

                isOk := and(success, mload(_pPairing))
            }

            let pMem := mload(0x40)
            mstore(0x40, add(pMem, pLastMem))

            // Validate that all evaluations ∈ F
            
            checkField(calldataload(add(_pubSignals, 0)))
            
            checkField(calldataload(add(_pubSignals, 32)))
            
            checkField(calldataload(add(_pubSignals, 64)))
            
            checkField(calldataload(add(_pubSignals, 96)))
            
            checkField(calldataload(add(_pubSignals, 128)))
            
            checkField(calldataload(add(_pubSignals, 160)))
            
            checkField(calldataload(add(_pubSignals, 192)))
            
            checkField(calldataload(add(_pubSignals, 224)))
            
            checkField(calldataload(add(_pubSignals, 256)))
            
            checkField(calldataload(add(_pubSignals, 288)))
            
            checkField(calldataload(add(_pubSignals, 320)))
            
            checkField(calldataload(add(_pubSignals, 352)))
            
            checkField(calldataload(add(_pubSignals, 384)))
            
            checkField(calldataload(add(_pubSignals, 416)))
            
            checkField(calldataload(add(_pubSignals, 448)))
            
            checkField(calldataload(add(_pubSignals, 480)))
            
            checkField(calldataload(add(_pubSignals, 512)))
            
            checkField(calldataload(add(_pubSignals, 544)))
            
            checkField(calldataload(add(_pubSignals, 576)))
            
            checkField(calldataload(add(_pubSignals, 608)))
            
            checkField(calldataload(add(_pubSignals, 640)))
            
            checkField(calldataload(add(_pubSignals, 672)))
            
            checkField(calldataload(add(_pubSignals, 704)))
            
            checkField(calldataload(add(_pubSignals, 736)))
            
            checkField(calldataload(add(_pubSignals, 768)))
            
            checkField(calldataload(add(_pubSignals, 800)))
            
            checkField(calldataload(add(_pubSignals, 832)))
            
            checkField(calldataload(add(_pubSignals, 864)))
            
            checkField(calldataload(add(_pubSignals, 896)))
            
            checkField(calldataload(add(_pubSignals, 928)))
            
            checkField(calldataload(add(_pubSignals, 960)))
            
            checkField(calldataload(add(_pubSignals, 992)))
            
            checkField(calldataload(add(_pubSignals, 1024)))
            
            checkField(calldataload(add(_pubSignals, 1056)))
            
            checkField(calldataload(add(_pubSignals, 1088)))
            
            checkField(calldataload(add(_pubSignals, 1120)))
            
            checkField(calldataload(add(_pubSignals, 1152)))
            
            checkField(calldataload(add(_pubSignals, 1184)))
            
            checkField(calldataload(add(_pubSignals, 1216)))
            
            checkField(calldataload(add(_pubSignals, 1248)))
            
            checkField(calldataload(add(_pubSignals, 1280)))
            
            checkField(calldataload(add(_pubSignals, 1312)))
            
            checkField(calldataload(add(_pubSignals, 1344)))
            
            checkField(calldataload(add(_pubSignals, 1376)))
            
            checkField(calldataload(add(_pubSignals, 1408)))
            
            checkField(calldataload(add(_pubSignals, 1440)))
            
            checkField(calldataload(add(_pubSignals, 1472)))
            
            checkField(calldataload(add(_pubSignals, 1504)))
            
            checkField(calldataload(add(_pubSignals, 1536)))
            
            checkField(calldataload(add(_pubSignals, 1568)))
            
            checkField(calldataload(add(_pubSignals, 1600)))
            
            checkField(calldataload(add(_pubSignals, 1632)))
            
            checkField(calldataload(add(_pubSignals, 1664)))
            
            checkField(calldataload(add(_pubSignals, 1696)))
            
            checkField(calldataload(add(_pubSignals, 1728)))
            
            checkField(calldataload(add(_pubSignals, 1760)))
            
            checkField(calldataload(add(_pubSignals, 1792)))
            
            checkField(calldataload(add(_pubSignals, 1824)))
            
            checkField(calldataload(add(_pubSignals, 1856)))
            
            checkField(calldataload(add(_pubSignals, 1888)))
            
            checkField(calldataload(add(_pubSignals, 1920)))
            
            checkField(calldataload(add(_pubSignals, 1952)))
            
            checkField(calldataload(add(_pubSignals, 1984)))
            
            checkField(calldataload(add(_pubSignals, 2016)))
            
            checkField(calldataload(add(_pubSignals, 2048)))
            
            checkField(calldataload(add(_pubSignals, 2080)))
            
            checkField(calldataload(add(_pubSignals, 2112)))
            
            checkField(calldataload(add(_pubSignals, 2144)))
            
            checkField(calldataload(add(_pubSignals, 2176)))
            
            checkField(calldataload(add(_pubSignals, 2208)))
            
            checkField(calldataload(add(_pubSignals, 2240)))
            
            checkField(calldataload(add(_pubSignals, 2272)))
            
            checkField(calldataload(add(_pubSignals, 2304)))
            
            checkField(calldataload(add(_pubSignals, 2336)))
            
            checkField(calldataload(add(_pubSignals, 2368)))
            
            checkField(calldataload(add(_pubSignals, 2400)))
            
            checkField(calldataload(add(_pubSignals, 2432)))
            
            checkField(calldataload(add(_pubSignals, 2464)))
            
            checkField(calldataload(add(_pubSignals, 2496)))
            
            checkField(calldataload(add(_pubSignals, 2528)))
            
            checkField(calldataload(add(_pubSignals, 2560)))
            
            checkField(calldataload(add(_pubSignals, 2592)))
            

            // Validate all evaluations
            let isValid := checkPairing(_pA, _pB, _pC, _pubSignals, pMem)

            mstore(0, isValid)
             return(0, 0x20)
         }
     }
 }
