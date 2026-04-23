[plugin name=tsex]
指定可能属性
hotkey：ゲーム画面リロードのホットキーを変更できます。指定の仕方はkeyConfig.jsに書いてあるURL見てください
back：「ひとつ戻る」で戻れる範囲を指定します。初期値は100です。あんまり大きい値にするとメモリをバカ食いするのでほどほどに設定してください。
error：開発者ツールのconsoleタブに表示されるエラーをゲーム画面側に表示させます。このエラーメッセージをスクショしてツイッターに流すと解決の早道になるかも、ならないかも

;ゲーム

*start
[cm]

[position layer=message0 width=950 height=300 top=420 left=40]
[position layer=message0 page=fore frame="frame.png" margint="57" marginl="85" marginr="160" marginb="30"]

;苗字
あなたの苗字を入力してください。
[edit name="f.last_name" left=490 top=300 width=300 height=40 size=24 initial=""]
[button x=590 y=400 target="*last_jump" graphic="edit.png"]
[s]

*last_jump
[dialog type="confirm" text="この苗字でよろしいですか？" target="*last_ok" target_cancel="*start"]
[s]

*last_ok
[commit]
[cm]
[jump target="*input_first"]

;名前
*input_first
[cm]

あなたの名前を入力してください。
[edit name="f.first_name" left=490 top=300 width=300 height=40 size=24 initial=""]
[button x=590 y=400 target=*first_jump graphic=edit.png]
[s]

*first_jump
[dialog type=confirm text="この名前でよろしいですか？" target=*first_ok target_cancel="*input_first"]
[s]

*first_ok
[commit]
[cm]
[jump target=*confirm_all]

*confirm_all
[cm]

ようこそ、[emb exp="f.last_name"] [emb exp="f.first_name"]さん。[l][r]
これからあなたの物語が始まります。[l][cm]
まずは日記を書いてみましょう。[l][cm]

[layopt layer="message0" visible="false"]

[bg storage=room1.png time=1000]

;日記シーン及び外部送信試作壱号
ID入力[p]
[button x=590 y=400 target=*id_commit graphic=edit.png]
[edit name="f.player_id" left=490 top=300 width=300 height=40 size=24 initial="配布されたIDを入力してください"]
[s]

*id_commit
[commit]
[cm]

;日記用背景変更
[bg storage=room5.png time=1000]

;位置微調整、初期値設定
日記入力[p]
[iscript]
var html = `
<textarea id="diary_input"
 style="position:absolute; left:50%; top:50%; transform:translate(-50%, -50%);
        width:700px; height:380px; font-size:16px;">
        最近あった嬉しかったこと、悲しかったことなどの出来事と、その時のあなたの感情について、自由に書いてみましょう。
        </textarea>

<img src="./data/image/edit.png" id="commit_btn"
 style="position:absolute; left:50%; top:75%; transform:translateX(-50%);
        width:64px; cursor:pointer;">
`;

$("body").append(html);

document.getElementById("commit_btn").onclick = function(){
    $("#commit_btn").hide();
    $("#commit_btn").remove();
    TYRANO.kag.ftag.startTag("jump", {target:"*ans1_commit"});
};
[endscript]
[s]

*ans1_commit
[iscript]
var textarea = document.getElementById('diary_input');
if(textarea) {
    tf.input1 = textarea.value;
    textarea.remove();
}
[endscript]
[freeimage layer=1]
[cm]

[iscript]
var endpoint = "https://script.google.com/macros/s/AKfycbxPZ7oQ03gLZLGqNzhyrJ7YDHR5W8ADCrt839UnMDVzm8Rsf8Ac45-qRdow7NbzHfNd/exec";
var pid = f.player_id;
var a1 = tf.input1;

var payload = {
    player_id: pid,
    answer1: a1
};

fetch(endpoint, {
    method: "POST",
    headers: {"Content-Type": "application/json"},
    body: JSON.stringify(payload)
}).then(function(res){return res.text();}).then(function(text){console.log(text);}).catch(function(err){console.error(err);});
[endscript]
[cm]

[mask time="1000"]
[bg time="0" storage="room1.png"]
[mask_off time="1000" wait="true"]

[layopt layer="message0" visible="true"]

私の名前は[emb exp="f.last_name"] [emb exp="f.first_name"]。少し前に、この
[ruby text="けい"]炯[ruby text="けい"]炯高校に転入してきた。[l][r]
まだこの学校の空気にすっかり慣れた、というわけではない。[l][r]
けれど、クラスメイトは個性豊かな人ばかりで、退屈だけはしそうにない。[l][cm]
……さて、今日の時間割は——[l][cm]

[layopt layer="message0" visible="false"]

[mask time="1000"]
[bg storage=room2.png time=3000]
[mask_off time="1000" wait="true"]

[layopt layer="message0" visible="true"]

#私
「おはよう！」[l][cm]

[ptext name="chara_name_area" layer=message0 width="950" color=white x=100 y=430 size=26]
[chara_config ptext="chara_name_area"]

#
「オヤ、[emb exp="f.last_name"]君でしたか。おはようございます」[l][cm]

;斗南登場
[chara_new name="hoshinami" storage="hoshinami1.png" jname="斗南一人"]
[chara_show name="hoshinami"]

#私
「月曜から早いね、[ruby text="ほし"]斗[ruby text="なみ"]南君！　もう来てたんだ」[l][cm]

#hoshinami
「エエ、朝の教室には、どうにも観察せずにはいられない不思議な魅力があるのです。[r]
日ごとに、机椅子やら散乱した[ruby text="かみ"]紙[ruby text="くず"]屑やらが、まるで生あるもののように、僅かに、しかし確かに、姿を変えている」[l][cm]
「ホラ、君の椅子も、先週の金曜から[ruby text="いっ"]一[ruby text="すん"]寸ばかりずれていますよ」[l][cm]

#私
「ええと、一寸って確か3センチくらいだっけ？　隣の席とはいえ、そんなに細かいところまで、よく見てるね！」[l][cm]

;斗南の表情登録・変更　niko
[chara_face name="hoshinami" face="niko" storage="hoshinami7.png"]
[chara_mod name="hoshinami" face="niko"]

#hoshinami
「ハハ、それが私の楽しみですからね。……さて、朝礼まで、まだ[ruby text="いく"]幾らか時間があります。それに、君の[ruby text="まぶた"]瞼は[ruby text="どん"]緞[ruby text="ちょう"]帳のように重たげですね。[r]
どうです、少し、頭の体操でもしてみませんか」[l][cm]

#私
「いいね、やろう」[l][cm]

[chara_mod name="hoshinami" face="default"]

#hoshinami
「それでは一つ、君に問題を出しましょう。……『[font color="0xffaabb"][ruby text="さい"]細[ruby text="じょ"]叙[resetfont]』とは、一体どんな意味を持つ言葉か、君は知っていますか」[l][r]

[glink x="320" y="200" width="400" text="くわしく叙述すること。" target=*select1 color="white"]
[glink x="320" y="350" width="400" text="主観的な印象や感想を箇条書きで羅列すること。" target=*select2 color="white"]
[s]

*select1
[cm]

#hoshinami
「お見事です。細叙するまでもないことでしたね」[l][cm]

#私
「やった！」[l][cm]

#
「細叙」、覚えておこう。[l][cm]

@jump target=*common1

*select2
[cm]

[chara_face name="hoshinami" face="bikkuri" storage="hoshinami4.png"]
[chara_mod name="hoshinami" face="bikkuri"]

#hoshinami
「ホウ。君はそう考えたんですね。[l][r]
気にするほどでもありませんよ。知らなければ、意味を取り違えるのはごく自然なことですから」[l][cm]

[chara_mod name="hoshinami" face="default"]

#hoshinami
「『細叙』とは、つまり、情景や感触といった様々の事柄を、顕微鏡を覗き、拡大されたものを眺めるように、細部まで叙述することを意味する言葉なのです。[l][r]
どうです、今の説明で、少しは焦点が合ったでしょうか」[l][cm]

#私
「うん、色々な事柄について、細かなところまで叙述、つまり順を追って述べることだね！[r]
覚えておこう」[l][cm]

@jump target=*common1

*common1
[cm]

;砂上登場、サウンド追加の必要アリ
#私
「あ、砂上君！　おはよう」[l][cm]

[chara_new name="sunagami" storage="sunagami1.png" jname="砂上桃士楼"]
[chara_show name="sunagami"]

#sunagami
「[emb exp="f.last_name"]さん。斗南君も、早いね。何か、用事でもあったのかい」[l][cm]

#私
「まだ転校したばかりだから、緊張して早く目が覚めちゃうんだよね。そういう砂上君は？」[l][cm]

#sunagami
「自室にいても、おしゃべりする相手がいなくてひまなんだよ。[r]
君たちは、何を話していたんだい」[l][cm]

#
「意味当てクイズをやってたよ」[l][cm]

#hoshinami
「そうですね」[l][cm]

#sunagami
「やろうよ！　僕も一つ考えてみるよ」[l][cm]
「『[font color="0xffaabb"][ruby text="こう"]狡[ruby text="ち"]智[resetfont]』の意味は何でしょう」[l][cm]

[glink x="320" y="200" width="400" text="戦略的で優れた判断力。" target=*select5 color="white"]
[glink x="320" y="350" width="400" text="ずるい考え。悪がしこい知恵。" target=*select6 color="white"]
[s]

*select5
[cm]

#sunagami
「『ずるい』ってね、漢字では『狡い』、と書くのだよ。つまり、ずるい知恵、ってことさ」[l][cm]
「知らなかったのなら、君はそれだけ、濁った考えとは無縁な、純粋な人間だということだよ」[l][cm]

#
優しくフォローしてもらった……「狡智」、覚えておこう。[l][cm]

@jump target=*common3

*select6
[cm]

#sunagami
「その通り！　『ずるい』ってね、漢字では『狡い』、と書くのだよ。少し簡単すぎたかも知れないね」[l][cm]

#
やった！　「狡智」、覚えておこう。[l][cm]

@jump target=*common3

*common3
[cm]

#sunagami
「……『本当に、私はあの手紙の一行[ruby text="いち"]々[ruby text="いち"]々に狡智の限りを尽くしてみたのです。』というのが、僕の好きな小説にあってね。気になるなら、こんど持ってこようか」[l][cm]

#私
「お願いします」[l][cm]

#sunagami
「もちろんだよ。……ところで、君たち、今日はどんな授業があるか知らないかい」[l][cm]

#hoshinami
「エエ、時間割のことですね。……五限が科学、六限が国語と記憶しているのですが、他のものは、どうも曖昧でしてね」[l][cm]

#sunagami
「その二つがあるなら、今日はもう上出来じゃないか。あとは、始めてしまえば、どうにかなるさ」[l][cm]
「……おや？　どうやら、自分たちが話しているうちに、教室の大半は揃ったようだよ」[l][cm]

[chara_mod name="hoshinami" face="niko"]

#hoshinami
「エエ。それでは本日も、ひとつ腰を据えて、お勉強に取り掛かるといたしましょう」[l][cm]

[layopt layer="message0" visible="false"]

[mask time="1000"]
[chara_hide_all]
[mask_off time="1000" wait="true"]

[layopt layer="message0" visible="true"]

;チャイムの音！

[chara_show name="hoshinami"]

#hoshinami
「——という具合で、プリズムに白い光を通しますと、壁に赤から紫へと連続した光の帯が現れますが、光というものは、波長が長いものほど進むのが速く、波長が短いものほど進むのが遅いのです。つまり屈折する度合いの違い、それが姿を現す瞬間を目撃しているわけなのです」[l][cm]
「魔法でもなんでもないのですけど、なんだか夢を見ているような気がして、見入ってしまいますね。……[emb exp="f.last_name"]君？」[l][cm]

#私
「あ、聞いてるよ！　屈折率の差が可視化されてるんだよね。[r]
それはそうと、斗南君、本当に物理が好きなんだね。前でも授業してるから、先生が二人いるみたいだったよ」[l][cm]

[chara_mod name="hoshinami" face="niko"]

#hoshinami
「ハハハハ……そう言われると、少し照れますね」[l][cm]
「ところで、[emb exp="f.last_name"]君、消しゴムがあったら、[ruby text="ちょ"]一[ruby text="っと"]寸貸して[ruby text="く"]呉れませんか」[l][cm]

#私
「いいよ！　はいどうぞ」[l][cm]

#hoshinami
「ありがとうございます。助かりましたよ」[l][cm]

#私
「いえいえ」[l][cm]

#
次は国語だっけ。斗南君の授業面白かったな。[l][cm]

[chara_hide name="hoshinami"]

;チャイムの音！

#国語教師
「今日は、言文一致体で『自分』をテーマに文章を書いてみましょう」[l][cm]

#私
なんだそれ。[l][cm]

#国語教師
「あまり聞かない言葉でしょうから難しく聞こえるかもしれませんが、[ruby text="げん"]言[ruby text="ぶん"]文[ruby text="いっ"]一[ruby text="ち"]致[ruby text="たい"]体というのは、言文一致の趣意で書かれる文体、話し言葉に近い口語体で文章を書く形式のことです」[l][cm]

#
独り言みたいな感じなのかな？[l][cm]

#私
「うーん……」[l][cm]

[chara_show name="hoshinami"]

#hoshinami
「オヤ、どうやら持て余しているようですね」[l][cm]

#私
「うん、言文一致体で書かれた小説をあまり読んだことがないからかな。どうやって書けばいいんだろう」[l][cm]

#hoshinami
「そうですね。[ruby text="ま"]先ずは自分自身を顕微鏡にかけて覗くと見えてくる、まだ羽化しきらぬ色々の思考を、不完全な影のまま[ruby text="かき"]書[ruby text="と"]留めるのです。[l][r]
そのうちに、他の誰にも見えぬ、君独自の世界が、紙の上に映し出される筈です」[l][cm]

#私
「ありがとう、参考になったよ！」[l][cm]

[chara_hide name="hoshinami"]

#
……えらく抽象的だったな……[l][cm]

;チャイム　

#
結局うまく書けなくて宿題になっちゃった……次回の国語は明後日か。放課後図書室に行って終わらせよう。[l][cm]

[layopt layer="message0" visible="false"]

[mask time="1000"]
[bg storage=room3.png time=3000]
[mask_off time="1000" wait="1000"]

[layopt layer="message0" visible="true"]

#
どうしたものか……[l][cm]

#
「お勉強は順調かい」[l][cm]

[chara_show name="sunagami"]

#私
「砂上君！」[l][cm]

#sunagami
「なに、たいした事じゃないがね、ずいぶんむずかしい顔をした君を見かけたのだよ。[l][r]
何か助けになれるかと思って、かえって邪魔になるかも知れないけど、……」[l][cm]

#私
「ううん、大丈夫だよ！　ちょうど詰まってたところだから」[l][cm]

#sunagami
「今日の国語のかい」[l][cm]

#私
「うん、斗南君にも助けてもらったんだけど、どうしても書くと説明っぽくなるんだよ」[l][cm]

[chara_face name="sunagami" face="niko" storage="sunagami4.png"]
[chara_mod name="sunagami" face="niko"]

#sunagami
「ようし、それじゃ、本を読んでみよう。言葉の間合いが[ruby text="ふう"]風[ruby text="がわ"]変りで、気に入ってるのがあるんだよ」[l][cm]

#
何か掴めるかもしれない。読んでみよう。[l][cm]

;砂上消します
[chara_hide name="sunagami"]

;message0を変形
[position layer="message0" frame="frame1.png" width=1140 height=700 top=0 left=70]

;本の背景へ変更
[bg storage=room4.png time=3000]

[position vertical=true]

[font bold="false" color="black"]

_　つまり自分には、人間の営みというものが[ruby text="いま"]未だに何もわかっていない、という事になりそうです。[l]
自分の幸福の観念と、世のすべての人たちの幸福の観念とが、まるで食いちがっているような不安、自分はその不安のために夜々、[ruby text="てん"]転[ruby text="てん"]輾し、[ruby text="しん"]呻[ruby text="ぎん"]吟し、発狂しかけた事さえあります。[l]自分は、いったい幸福なのでしょうか。[l]
自分は小さい時から、実にしばしば、[ruby text="し"]仕[ruby text="あわ"]合せ者だと人に言われて来ましたが、自分ではいつも地獄の思いで、かえって、自分を仕合せ者だと言ったひとたちのほうが、比較にも何にもならぬくらいずっとずっと安楽なように自分には見えるのです。[l][r][r]
_　自分には、[ruby text="わざわ"]禍いのかたまりが十個あって、その中の一個でも、隣人が[ruby text="せ"]脊[ruby text="お"]負ったら、その一個だけでも充分に隣人の生命取りになるのではあるまいかと、思った事さえありました。[l][r][r][r]
_　つまり、わからないのです。[l]隣人の苦しみの性質、程度が、まるで見当つかないのです。[l]
プラクテカルな苦しみ、ただ、めしを食えたらそれで解決できる苦しみ、しかし、それこそ最も強い苦痛で、自分の例の十個の禍いなど、吹っ飛んでしまう程の、[ruby text="せい"]凄[ruby text="さん"]惨な[ruby text="あ"]阿[ruby text="び"]鼻地獄なのかも知れない、それは、わからない、しかし、それにしては、よく自殺もせず、発狂もせず、政党を論じ、絶望もせず、屈せず生活のたたかいを続けて行ける、苦しくないんじゃないか？[l]
_　エゴイストになりきって、しかもそれを当然の事と確信し、いちども自分を疑った事が無いんじゃないか？[l]
_　それなら、楽だ、しかし、人間というものは、皆そんなもので、またそれで満点なのではないかしら、わからない、……[l]
夜はぐっすり眠り、朝は爽快なのかしら、どんな夢を見ているのだろう、道を歩きながら何を考えているのだろう、金？[l]
_　まさか、それだけでも無いだろう、人間は、めしを食うために生きているのだ、という説は聞いた事があるような気がするけれども、金のために生きている、という言葉は、耳にした事が無い、いや、しかし、ことに依ると、……[l]
いや、それもわからない、……[l]考えれば考えるほど、自分には、わからなくなり、自分ひとり全く変っているような、不安と恐怖に襲われるばかりなのです。[l]
自分は隣人と、ほとんど会話が出来ません。[l]何を、どう言ったらいいのか、わからないです。[l][r][r]
_　そこで考え出したのは、[ruby text="どう"]道[ruby text="け"]化でした。[l][r][r]
_　それは、自分の、人間に対する最後の求愛でした。[l]自分は、人間を極度に恐れていながら、それでいて、人間を、どうしても思い切れなかったらしいのです。[l]
そうして自分は、この道化の一線でわずかに人間に繋がる事が出来たのでした。[l]おもてでは、絶えず笑顔をつくりながらも、内心は必死の、それこそ千番に一番の兼ね合いとでもいうべき危機一髪の、油汗流してのサーヴィスでした。[l][r][r]
_　自分は子供の頃から、自分の家族の者たちに対してさえ、彼等がどんなに苦しく、またどんな事を考えて生きているのか、まるでちっとも見当つかず、ただおそろしく、その気まずさに堪える事が出来ず、既に道化の上手になっていました。[l]
つまり、自分は、いつのまにやら、一言も本当の事を言わない子になっていたのです。[l][r][r]
_　その頃の、家族たちと一緒にうつした写真などを見ると、他の者たちは皆まじめな顔をしているのに、自分ひとり、必ず奇妙に顔をゆがめて笑っているのです。[l]これもまた、自分の幼く悲しい道化の一種でした。[l][r][r]
_　また自分は、肉親たちに何か言われて、[ruby text="くち"]口[ruby text="ごた"]応えした事はいちどもありませんでした。[l]
そのわずかなおこごとは、自分には[ruby text="へき"]霹[ruby text="れき"]靂の如く強く感ぜられ、狂うみたいになり、口応えどころか、そのおこごとこそ、謂わば万世一系の人間の「真理」とかいうものに違いない、自分にはその真理を行う力が無いのだから、もはや人間と一緒に住めないのではないかしら、と思い込んでしまうのでした。[l]
だから自分には、言い争いも自己弁解も出来ないのでした。[l]ひとから悪く言われると、いかにも、もっとも、自分がひどい思い違いをしているような気がして来て、いつもその攻撃を黙して受け、内心、狂うほどの恐怖を感じました。[l][r][r]
_　それは誰でも、人から非難せられたり、怒られたりしていい気持がするものでは無いかも知れませんが、自分は怒っている人間の顔に、[ruby text="し"]獅[ruby text="し"]子よりも[ruby text="わに"]鰐よりも竜よりも、もっとおそろしい動物の本性を見るのです。[l]
ふだんは、その本性をかくしているようですけれども、何かの機会に、たとえば、牛が草原でおっとりした形で寝ていて、突如、尻尾でピシッと腹の[ruby text="あぶ"]虻を打ち殺すみたいに、不意に人間のおそろしい正体を、怒りに依って暴露する様子を見て、自分はいつも髪の逆立つほどの[ruby text="せん"]戦[ruby text="りつ"]慄を覚え、この本性もまた、人間の生きて行く資格の一つなのかも知れないと思えば、ほとんど自分に絶望を感じるのでした。[l][r][r]
_　人間に対して、いつも恐怖に震いおののき、また、人間としての自分の言動に、みじんも自信を持てず、そうして自分ひとりの[ruby text="おう"]懊[ruby text="のう"]悩は自分の中の小箱に秘め、その憂鬱、ナアヴァスネスを、ひたかくしに隠して、ひたすら無邪気の楽天性を装い、自分はお道化たお変人として、次第に完成されて行きました。[l][r][r][r][r]

[font color=black size=18]
_　　　　　　　　　　　　　　　　　　　（太宰治『人間失格』）[l]

[resetfont]
[layopt layer=message0 visible=false]

[bg storage=room3.png time=3000]

[layopt layer=message0 visible=true]
[position layer=message0 width=950 height=300 top=420 left=40]
[position layer=message0 page=fore frame="frame.png" margint="57" marginl="85" marginr="160" marginb="30"]
[position vertical=false]

#
……[l][cm]

[chara_show name="sunagami"]

#sunagami
「読み終わったかい、少しは助けになったかな」[l][cm]

#私
「うん！　なんだか句読点が多かったんだけど、こんなに使ってもいいんだね。[l][r]
点があったからか、独特の勢いがあったよ。思考の流れがそのまま見えるみたいな」[l][cm]

#sunagami
「おや、いいところを突くじゃないか。君もなかなか、侮れないね」[l][cm]

[chara_face name="sunagami" face="bikkuri" storage="sunagami5.png"]
[chara_mod name="sunagami" face="bikkuri"]

#sunagami
「ああ、もう下校の時間かい」[l][cm]

#私
「時間が経つの早かったな。じゃあ帰ろう！」[l][cm]

[layopt layer="message0" visible="false"]

[mask time="1000"]
[bg time="0" storage="room6.png"]
[chara_mod name="sunagami" face="default"]
[mask_off time="1000" wait="true"]

[layopt layer="message0" visible="true"]

#私
「今日はありがとう！　勉強になったよ」[l][cm]
「砂上君、今日は偶然図書室で会ったけど、放課後は毎日そこにいるの？」[l][cm]

#sunagami
「たいていはそこにいるよ。他人の頭の中をのぞかせてくれる本は、偉大だからね」[l][cm]

#私
「確かに。自分には見えない世界があの中に詰まってるのって楽しいよね」[l][cm]
「……そういえば、寮戻ってからはどうしてるの？」[l][cm]

#sunagami
「もっぱら詰将棋さ。[l][r]
ほら、僕はどっちかというと、外を走り廻るよりも、書斎の椅子に腰かけているほうが、さまになるだろう？」[l][cm]

#私
「その割に、朝は遅刻ぎりぎりになって教室に飛び込んでくるけどね？　今日は違ったけど」[l][cm]
「それにしても、詰将棋ってなんだかかっこいいね！　でも、頭を使いっぱなしで疲れないの？」[l][cm]

#sunagami
「どうも、僕は区切りをつけるのが下手なようでね」[l][cm]

#私
「集中すると止まらなくなるよね、つい楽しくて。[l][r]
また今度、将棋教えてよ。もっと砂上君と色々話したいし！」[l][cm]

#sunagami
「ああ、もちろん」[l][cm]
「……それじゃあ、もうそろそろ君の寮に着く頃だ。またあしたね」[l][cm]

#私
「またね！」[l][cm]

[layopt layer="message0" visible="false"]

[mask time="1000"]
[bg time="0" storage="room1.png"]
[chara_hide name="sunagami"]
[mask_off time="1000" wait="true"]

[layopt layer="message0" visible="true"]

#
今日は色んなことがあったな。日記に書いておこう。[l][cm]

[layopt layer="message0" visible="false"]

[bg storage=room1.png time=1000]


;日記シーン及び外部送信（二回目）
ID入力[p]
[button x=590 y=400 target=*id_commit2 graphic=edit.png]
[edit name="f.player_id" left=490 top=300 width=300 height=40 size=24 initial="配布されたIDを入力してください"]
[s]

*id_commit2
[commit]
[cm]

;日記用背景変更
[bg storage=room5.png time=1000]

;位置微調整、初期値設定
日記入力[p]
[iscript]
var html = `
<textarea id="diary_input2"
 style="position:absolute; left:50%; top:50%; transform:translate(-50%, -50%);
        width:700px; height:380px; font-size:16px;">
        今日新しく学んだこと、楽しかった会話などの出来事を、自分の感情も交えながら書いてみましょう。
        </textarea>

<img src="./data/image/edit.png" id="commit_btn2"
 style="position:absolute; left:50%; top:75%; transform:translateX(-50%);
        width:64px; cursor:pointer;">
`;

$("body").append(html);

document.getElementById("commit_btn2").onclick = function(){
    var textarea = document.getElementById('diary_input2');
    if(textarea){
        tf.input2 = textarea.value;
        textarea.remove();
    }
    $("#commit_btn2").remove();
    TYRANO.kag.ftag.startTag("jump", {target:"*after_diary2"});
};
[endscript]

[s]

*after_diary2
[freeimage layer=1]
[cm]

[iscript]
var endpoint = "https://script.google.com/macros/s/AKfycbxPZ7oQ03gLZLGqNzhyrJ7YDHR5W8ADCrt839UnMDVzm8Rsf8Ac45-qRdow7NbzHfNd/exec";
var pid = f.player_id;
var a2 = tf.input2;

var payload = {
    player_id: pid,
    answer1: a2
};

fetch(endpoint, {
    method: "POST",
    headers: {"Content-Type": "application/json"},
    body: JSON.stringify(payload)
}).then(function(res){return res.text();}).then(function(text){console.log(text);}).catch(function(err){console.error(err);});
[endscript]
[cm]

[mask time="1000"]
[bg time="0" storage="room1.png"]
[mask_off time="1000" wait="true"]

[layopt layer="message0" visible="true"]

#
おやすみ……[l][cm]

[layopt layer="message0" visible="false"]

[mask time="1000"]
[mask_off time="1000" wait="true"]

[layopt layer="message0" visible="true"]

#
今日も頑張ろう。[l][cm]

[layopt layer="message0" visible="false"]

[mask time="1000"]
[bg time="0" storage="room2.png"]
[mask_off time="1000" wait="true"]

[layopt layer="message0" visible="true"]

#私
「おはよう！」[l][cm]

[chara_show name="hoshinami"]

#hoshinami
「おはようございます」[l][cm]

#私
「やっぱり早いね、斗南君」[l][cm]

[chara_show name="sunagami"]

#sunagami
「おはよう、[emb exp="f.last_name"]さん」[l][cm]

#私
「砂上君！　早いね」[l][cm]

#sunagami
「うん、眼が覚めちゃったんだ。太陽に追いかけられる夢を見てね、……」[l][cm]

#
「砂上！」[l][cm]

[chara_face name="hoshinami" face="bikkuri" storage="hoshinami4.png"]
[chara_mod name="hoshinami" face="bikkuri"]

#hoshinami
「アラ」[l][cm]

[chara_hide name="hoshinami"]

[chara_new name="kudo" storage="kudo1.png" jname="久道茨"]
[chara_show name="kudo"]

[chara_face name="kudo" face="magao" storage="kudo2.png"]

[chara_mod name="kudo" face="magao"]

#sunagami
「おはよう、久道さん。[ruby text="い"]好い朝だね」[l][cm]

#
久道さん？　学級委員の人だっけ……[l][cm]

#kudo
「朝礼の後、廊下に来い。話がある」[l][cm]

[chara_mod name="sunagami" face="bikkuri"]

#sunagami
「僕、なにかした覚えはないんだけど」[l][cm]

[chara_face name="kudo" face="kusha" storage="kudo4.png"]
[chara_mod name="kudo" face="kusha"]

[chara_hide name="sunagami"]

#kudo
「それと斗南！　君はまた旧校舎に入ったそうだな？　次は許さないぞ」[l][cm]

[chara_show name="hoshinami"]

[chara_face name="hoshinami" face="shunn" storage="hoshinami5.png"]
[chara_mod name="hoshinami" face="shunn"]

#hoshinami
「ハイ」[l][cm]

[chara_hide name="hoshinami"]

[chara_mod name="kudo" face="default"]

#kudo
「転校生、……木部だったか」[l][cm]

#私
「[emb exp="f.last_name"]です」[l][cm]

#kudo
「ああ、[emb exp="f.last_name"]。君もだ。知らなかったなら覚えておけ。旧校舎には立ち入るなよ」[l][cm]

#私
「はい」[l][cm]

[chara_show name="sunagami"]

#sunagami
「ところで、君たち、今日もクイズをしないかい」[l][cm]

[chara_show name="hoshinami"]

#私
「やろう！」[l][cm]

#hoshinami
「やりましょうか」[l][cm]

#sunagami
「今日は、僕から考えてあげるから」[l][cm]

#私
「楽しみだね」[l][cm]

[chara_mod name="hoshinami" face="niko"]

#hoshinami
「楽しみですね」[l][cm]

[chara_mod name="hoshinami" face="default"]

#sunagami
「ふふ、あんまり期待されちゃ、緊張しちゃうなあ、……」[l][cm]
「よし、いいのが浮かんだぞ」[l][cm]

#sunagami
「『[font color="0xffaabb"][ruby text="りん"]吝[ruby text="しょく"]嗇[resetfont]』って、どんな様子をさす言葉か、知ってるかい」[l][r]

[glink x="320" y="200" width="400" text="冷徹で、人を寄せつけないさま。" target=*select3 color="white"]
[glink x="320" y="350" width="400" text="ひどく物惜しみをすること。また、そのさま。けち。" target=*select4 color="white"]
[s]

*select3
[cm]

;不正解
#sunagami
「実は、それとは別の意味なんだ。……そう、久道君みたいなひとのことさ。[l][r]
ものをひどく惜しむひと、けちなひと。覚えたかい？」[l][cm]

#私
「覚えたよ」[l][cm]

#
久道君はケチなのか……[l][cm]

#sunagami
「それじゃ、こんど抜きうちで聞いてみよう」[l][cm]

@jump target=*common2

*select4
[cm]

;正解
#sunagami
「そう、久道君みたいなひとのことさ。ここは言葉に忠実に、称賛も節約しておこうかな」[l][cm]

@jump target=*common2

*common2
[cm]

#
「吝嗇」、覚えておこう。[l][cm]

[chara_hide name="hoshinami"]
[chara_show name="kudo"]

[chara_mod name="kudo" face="kusha"]

#kudo
「おい、けちとは何だ。砂上、君はおれがさもしい人間だと思っていたのか？」[l][cm]

#私
「さもしい？」[l][cm]

[chara_hide name="sunagami"]
[chara_show name="hoshinami"]

#hoshinami
「欲が深く、心が卑しく、品位に欠けていることですよ」[l][cm]

#私
「そうなの？」[l][cm]

[chara_mod name="kudo" face="magao"]

#kudo
「何を持つか、自分で決めるんだ。余計なものに支配されないことは豊かさであると思わないか？」[l][cm]

#
なるほど。[l][cm]

#kudo
「もう朝礼の時間だ。無駄話はここまでだ」[l][cm]
「それと[emb exp="f.last_name"]！　困ったことがあれば頼れ」[l][cm]

[chara_hide name="kudo"]
[chara_show name="sunagami"]

#sunagami
「彼、几帳面で、律儀な、いいひとなんだよ」[l][cm]

#
久道君、ケチでいい人なんだな。[l][cm]

[layopt layer="message0" visible="false"]

[mask time="1000"]
[chara_hide_all]
[mask_off time="1000" wait="true"]

[layopt layer="message0" visible="true"]

#
疲れたな。やっと昼休みだ！[l][cm]

[chara_show name="sunagami"]

#sunagami
「[emb exp="f.last_name"]さん！　今日は中庭に行かない？　陽射しが暖かいよ。斗南君は、もう行っちゃったけど」[l][cm]

#
行ってみよう。[l][cm]

[layopt layer="message0" visible="false"]

[mask time="1000"]
[bg time="0" storage=room8.png]
[chara_hide_all]
[mask_off time="1000" wait="true"] 

[layopt layer="message0" visible="true"]

#
緑が綺麗で、いい場所！[l][cm]

#
あれは……久道君だ！[l][cm]

#私
「久道君も一緒にどう？」[l][cm]

[chara_show name="kudo"]

[chara_mod name="kudo" face="magao"]

#kudo
「外は……まあ、長居はしないからな」[l][cm]

[chara_show name="sunagami"]

#sunagami
「ああ、彼、蛇が苦手なのだよ」[l][cm]

#
へえ、そうなんだ！　雰囲気が似てると思うんだけどなあ。[l][cm]

[chara_mod name="kudo" face="default"]

#kudo
「……あれはしゃがみ込んで何してる」[l][cm]

#私
「虫の観察かな」[l][cm]

#kudo
「前々からおれの言う事なんか聞かない。飯も勉強も放って、いつもそればかりだ。暇なのか？」[l][cm]

[chara_hide name="sunagami"]

[chara_show name="hoshinami"]
[chara_mod name="hoshinami" face="niko"]

#hoshinami
「まさか。あれは燃焼し続ける炎ですよ。観察対象は止めどなく姿を変えているのですからね、私も常に忙しいのですよ。こればかりは、止せません」[l][cm]

[chara_face name="kudo" face="mayu" storage="kudo3.png"]
[chara_mod name="kudo" face="mayu"]

#kudo
「はあ……お前にはつける薬がないな」[l][cm]

[chara_show name="sunagami"]

#sunagami
「ああ、優雅だなあ。おしゃべりしよう。久道君、何か一つ話してよ」[l][cm]

#kudo
「その振り方でまともに返せると思うなよ」[l][cm]

[chara_mod name="kudo" face="default"]

#kudo
「それじゃあ……遠い理想を追いつづけるべきか、現実的であるべきか。……君はどちらを選ぶ」[l][cm]

#
急だな……[l][cm]
努力が全て実るわけじゃないし、完璧を求めなくてもいいかもしれないな。……どっちが自分にとって正しい選択なんだろう？[l][cm]

#私
「うーん……」[l][cm]
「久道君はもう決まってるの？　答え」[l][cm]

#kudo
「ああ。……君はこれについて考えていろ。いい暇つぶしになる」[l][cm]
「おれは一刻も早くここを離れたい。授業には遅れるなよ」[l][cm]

[chara_mod name="sunagami" face="bikkuri"]

[chara_hide name="kudo"]

#
行っちゃった！[l][cm]

[layopt layer="message0" visible="false"]

[mask time="1000"]
[chara_hide_all]
[bg storage="room2.png" time="0"]
[mask_off time="1000" wait="true"]

[layopt layer="message0" visible="true"]

#
授業終わった！　放課後だ。[l][r]
せっかく下校まで時間があるから、図書室に行こうかな。[l][cm]

[chara_show name="sunagami"]

#sunagami
「[emb exp="f.last_name"]さん、何か用事？」[l][cm]

#私
「うん、図書室に行こうかなと思って」[l][cm]

#sunagami
「そうなのかい？　真面目だなあ。それじゃあ、僕もついて行くよ。[l][r]
斗南君もどうだい？」[l][cm]

[chara_show name="hoshinami"]

#hoshinami
「楽しそうですね。それじゃ、久道君もどうです？」[l][cm]

[chara_show name="kudo"]

#kudo
「なんだ。悪いが、おれは学級委員の仕事があるから」[l][cm]

#
そっか……。[l][cm]

[chara_hide name="kudo"]
[layopt layer="message0" visible="false"]

[mask time="1000"]
[chara_hide_all]
[bg storage="room3.png" time="0"]
[mask_off time="1000" wait="true"]

[layopt layer="message0" visible="true"]

#
久道君の本のシュミ、気になるんだけどなあ。[l][cm]

[chara_show name="hoshinami"]
[chara_mod name="hoshinami" face="bikkuri"]

#hoshinami
「ア」[l][cm]

#私
「何？」[l][cm]

[chara_mod name="hoshinami" face="shunn"]

#hoshinami
「用事を思い出しました。すみませんが、ここで失礼します」[l][cm]

[chara_show name="sunagami"]

#sunagami
「そうかい。まあ、仕方がないや。また一緒に行こう」[l][cm]

#hoshinami
「エエ。じゃ、[ruby text="また"]又明日に会いましょう」[l][cm]

[chara_hide name="hoshinami"]

#私
「結局昨日と同じになったね」[l][cm]

#sunagami
「はは。予定とはずいぶんちがうけどね」[l][cm]

#私
「気を取り直して、課題やろう」[l][cm]

[layopt layer="message0" visible="false"]

[mask time="1000"]
[chara_hide name="sunagami"]
[mask_off time="1000" wait="true"]

[layopt layer="message0" visible="true"]

#私
「砂上君」[l][cm]


[chara_show name="sunagami"]

#sunagami
「うん、何？」[l][cm]

#私
「息抜きにさ、何か読みたいんだけど、何かある？」[l][cm]

#sunagami
「ええっと、そうだな、……じゃあ、眼が覚めるのを教えてあげよう。[l][r]
いま国語の授業でやってる、言文一致体のやつさ」[l][cm]

#
どんな話だろう？　読んでみよう。[l][cm]

[chara_hide name="sunagami"]

;message0を変形
[position layer="message0" frame="frame1.png" width=1140 height=700 top=0 left=70]

;本の背景へ変更
[bg storage=room4.png time=3000]

[position vertical=true]

[font bold="false" color="black"]

_ ああああ[l][cm]

[resetfont]
[layopt layer=message0 visible=false]

[bg storage=room3.png time=3000]

[layopt layer=message0 visible=true]
[position layer=message0 width=950 height=300 top=480 left=150]
[position layer=message0 page=fore frame="frame.png" margint="65" marginl="85" marginr="90" marginb="60"]
[position vertical=false]

#
……[l][cm]

[chara_show name="sunagami"]

#sunagami
「眼は覚めた？」[l][cm]

#私
「バッチリだよ！」[l][cm]

#sunagami
「それはよかった。何か気になったところはあったかい」[l][cm]

#私
「うん！　短い文が繰り返されてて、ストレートに伝わってきたと思うよ。[l][r]
焦ってる時、確かに頭の中ではこんな風にしっちゃかめっちゃかなことを呟いてる気がする！」[l][cm]

#sunagami
「目のつけ所がいいじゃないか。作者は、それを、そのまま文字にするのがうまい」[l][cm]
「課題は、進みそうかい？」[l][cm]

#私
「いい気分転換と勉強になったよ！」[l][cm]
「続きに取り掛かろうかな」[l][cm]

[layopt layer="message0" visible="false"]

[mask time="1000"]
[chara_hide name="sunagami"]
[mask_off time="1000" wait="true"]

[layopt layer="message0" visible="true"]

#
よし、句読点……[l][cm]

#
「ふふ」[l][cm]

[layopt layer=message0 visible=false]
[bg storage="room9.png"]
[wait time="1000"]
[layopt layer=message0 visible=true]


#砂上桃士楼
「頑張ってるね」[l][cm]

#私
「……うん！　楽しいよ」[l][cm]

#砂上桃士楼
「あはは、僕もだよ」[l][cm]
「それじゃ、その調子で頑張ってね」[l][cm]

[layopt layer="message0" visible="false"]

[mask time="1000"]
[bg storage="room3.png" time="0"]
[mask_off time="1000" wait="true"]

[layopt layer="message0" visible="true"]

#
……[l][cm]
よし！[l][cm]

#私
「できた！」[l][cm]

[chara_show name="sunagami"]

#sunagami
「ほんとうかい？　やったじゃないか」[l][cm]

#私
「砂上君が面倒見てくれたからだよ」[l][cm]

#
下校の時間か！　楽しかったな。[l][cm]

[layopt layer="message0" visible="false"]

[mask time="1000"]
[chara_hide name="sunagami"]
[bg storage="room6.png" time="0"]
[mask_off time="1000" wait="true"]

[layopt layer="message0" visible="true"]

[chara_show name="sunagami"]

#sunagami
「君は、部屋に戻ったら何をするんだい」[l][cm]

#私
「毎日日記をつけてるよ」[l][cm]

#sunagami
「いいじゃないか。今日は何を書くんだい」[l][cm]

#私
「砂上君に課題を手伝ってもらった事かな？　まだ決まってないや」[l][cm]

#sunagami
「光栄だなあ。久道君や斗南君と話した事も、書いておいてよ」[l][cm]

#私
「うん！」[l][cm]

#sunagami
「じゃあ、またあしたね」[l][cm]

#私
「また明日！」[l][cm]

[layopt layer="message0" visible="false"]

[mask time="1000"]
[chara_hide name="sunagami"]
[bg storage="room1.png" time="0"]
[mask_off time="1000" wait="true"]

#
今日も色んなことがあったな。みんなとクイズをして、「吝嗇」って言葉を教えてもらって、ケチな久道君とも話して、放課後は図書室に行って……[l][r]
「遠い理想を追い続けるべきか、現実的であるべきか」って聞かれたんだっけ。考えてみようかな。日記に書いておこう。[l][cm]

[layopt layer="message0" visible="false"]

[bg storage=room1.png time=1000]


;日記シーン及び外部送信（三回目）
ID入力[p]
[button x=590 y=400 target=*id_commit3 graphic=edit.png]
[edit name="f.player_id" left=490 top=300 width=300 height=40 size=24 initial="IDを入力してください"]
[s]

*id_commit3
[commit]
[cm]

;日記用背景変更
[bg storage=room5.png time=1000]

;位置微調整、初期値設定
日記入力[p]
[iscript]
var html = `
<textarea id="diary_input3"
 style="position:absolute; left:50%; top:50%; transform:translate(-50%, -50%);
        width:700px; height:380px; font-size:16px;">
        今日新しく学んだこと、記憶に残った会話などの出来事を、自分の感情も交えながら書いてみましょう。
        </textarea>

<img src="./data/image/edit.png" id="commit_btn3"
 style="position:absolute; left:50%; top:75%; transform:translateX(-50%);
        width:64px; cursor:pointer;">
`;

$("body").append(html);

document.getElementById("commit_btn3").onclick = function(){
    var textarea = document.getElementById('diary_input3');
    if(textarea){
        tf.input3 = textarea.value;
        textarea.remove();
    }
    $("#commit_btn3").remove();
    TYRANO.kag.ftag.startTag("jump", {target:"*after_diary3"});
};
[endscript]

[s]

*after_diary3
[freeimage layer=1]
[cm]

[iscript]
var endpoint = "https://script.google.com/macros/s/AKfycbxPZ7oQ03gLZLGqNzhyrJ7YDHR5W8ADCrt839UnMDVzm8Rsf8Ac45-qRdow7NbzHfNd/exec";
var pid = f.player_id;
var a3 = tf.input3;

var payload = {
    player_id: pid,
    answer1: a3
};

fetch(endpoint, {
    method: "POST",
    headers: {"Content-Type": "application/json"},
    body: JSON.stringify(payload)
}).then(function(res){return res.text();}).then(function(text){console.log(text);}).catch(function(err){console.error(err);});
[endscript]
[cm]

[mask time="1000"]
[bg time="0" storage="room1.png"]
[mask_off time="1000" wait="true"]

[layopt layer="message0" visible="true"]

#
おやすみ……[l][cm]

[layopt layer="message0" visible="false"]

[mask time="1000"]
[mask_off time="1000" wait="true"]

[layopt layer="message0" visible="true"]

#
今日は国語があるな。頑張ろう。[l][cm]

[layopt layer="message0" visible="false"]

[mask time="1000"]
[bg time="0" storage="room2.png"]
[mask_off time="1000" wait="true"]

[layopt layer="message0" visible="true"]

#私
「おはよう！」[l][cm]

[chara_show name="hoshinami"]

#hoshinami
「おはようございます」[l][cm]

#私
「今日は提出物とかあったっけ？」[l][cm]

[chara_mod name="hoshinami" face="niko"]

#hoshinami
「ありませんよ。だから、昨晩はずっと空を眺めていたのです」[l][cm]

#私
「そうなの？　いいね！」[l][cm]

#hoshinami
「淡い流星を探していたのですよ。月は美しいですけれど、あまりに明るいために周りの星を消してしまうので、根気強く」[l][cm]

#私
「月の周りの星たちも難儀だなあ」[l][cm]

#hoshinami
「誰かが見ていないと、この世界に彼らが存在したという事実は残りませんからね」[l][cm]

#私
「確かにね。……ところで、願い事は何にしたの？」[l][cm]

[chara_mod name="hoshinami" face="niko"]

#hoshinami
「サア、何でしょうね？」[l][cm]