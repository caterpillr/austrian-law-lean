import AustrianLawLean.AktG.Kapitalerhoehung149
import AustrianLawLean.GmbHG.Verschmelzung96

/-!
# Übertragung des ganzen Vermögens einer Aktiengesellschaft (§§ 235 bis 237 AktG)

Fassung: RIS, geltende Fassung am 25. Dezember 2026, CC BY 4.0, Aktiengesetz (Gesetzesnummer `10002070`): § 235 (`NOR12038754`), seit 1. Juli 1996, § 236 (`NOR40109397`), § 237 (`NOR40109398`), beide seit 1. August 2009. Für die Zeit davor antwortet das Modul zu den §§ 236 und 237 nicht (`none`); die Vorfassungen `NOR12038755` (§ 236) und `NOR12036737` (§ 237) wurden gelesen (Stand 31. Juli 2009) und stimmen im Wortlaut mit der geltenden überein.

Zitate:
* **§ 235 AktG:**
  * § 235 Abs 1: „Eine Aktiengesellschaft kann ihr Vermögen im Weg der Gesamtrechtsnachfolge unter Ausschluß der Abwicklung auf den Bund, ein Bundesland oder eine Gemeinde übertragen.“
  * § 235 Abs 2 Satz 1: „Der Vorstand der übertragenden Gesellschaft hat mit der beteiligten Gebietskörperschaft einen Übertragungsvertrag abzuschließen oder einen schriftlichen Entwurf aufzustellen.“
  * § 235 Abs 2 Satz 2: „Für dessen Inhalt gilt § 220 Abs. 2 sinngemäß mit der Maßgabe, daß an die Stelle der Gewährung von Aktien der übernehmenden Gesellschaft und allfälliger barer Zuzahlungen das Entgelt für die Aktionäre der übertragenden Gesellschaft tritt.“
  * § 235 Abs 3 Satz 1: „Für die übertragende Gesellschaft gelten § 220 Abs. 3, §§ 220a bis 221a, § 225 Abs. 1 zweiter Satz und Abs. 2 erster und zweiter Satz, § 225a Abs. 1 zweiter Satz und §§ 227, 228 sinngemäß.“
  * § 235 Abs 3 Satz 2: „Die Vermögensübertragung ist vom Vorstand der übertragenden Gesellschaft zur Eintragung bei dem Gericht, in dessen Sprengel die übertragende Gesellschaft ihren Sitz hat, anzumelden.“
  * § 235 Abs 4 Satz 1: „Mit der Eintragung der Vermögensübertragung bei der übertragenden Gesellschaft treten die Rechtswirkungen gemäß § 225a Abs. 3 Z 1, 2 und 4 ein.“
  * § 235 Abs 4 Satz 2: „Im übrigen gelten § 222, §§ 225b bis 226, ausgenommen § 225e Abs. 3 zweiter Satz, § 230 sowie § 232 sinngemäß.“
  * § 235 Abs 4 Satz 3: „An die Stelle der übernehmenden Gesellschaft tritt die beteiligte Gebietskörperschaft.“
* **§ 236 AktG:**
  * § 236 Abs 1: „Eine Aktiengesellschaft, die den Betrieb von Versicherungsgeschäften zum Gegenstand hat, kann ihr Vermögen als Ganzes unter Ausschluß der Abwicklung auf einen Versicherungsverein auf Gegenseitigkeit übertragen.“
  * § 236 Abs 2 Satz 1: „Für die Vermögensübertragung gelten, soweit sich aus den folgenden Vorschriften nichts anderes ergibt §§ 220 bis 222, § 225 Abs. 1, Abs. 2 erster und zweiter Satz und Abs. 3, § 225a Abs. 1 und Abs. 3 Z 1, 2 und 4, §§ 225b bis 230, ausgenommen § 225e Abs. 3 zweiter Satz, sowie § 232 sinngemäß.“
  * § 236 Abs 2 Satz 2: „An die Stelle der übernehmenden Gesellschaft tritt der übernehmende Versicherungsverein auf Gegenseitigkeit, der kein kleiner Versicherungsverein sein darf.“
  * § 236 Abs 2 Satz 3: „An die Stelle der Hauptversammlung tritt das oberste Organ des Versicherungsvereins.“
  * § 236 Abs 2 Satz 4: „An die Stelle des Umtauschverhältnisses und allfälliger barer Zuzahlungen tritt das Entgelt für die Aktionäre der übertragenden Gesellschaft.“
  * § 236 Abs 3 Satz 1: „Der Beschluß der obersten Vertretung des Versicherungsvereins auf Gegenseitigkeit bedarf einer Mehrheit, die mindestens drei Viertel der abgegebenen Stimmen umfaßt.“
  * § 236 Abs 3 Satz 2: „Die Satzung kann diese Mehrheit durch eine größere ersetzen und noch andere Erfordernisse aufstellen.“
  * § 236 Abs 4 Satz 1: „Die übertragende Gesellschaft hat einen Treuhänder für den Empfang des Entgelts zu bestellen.“
  * § 236 Abs 4 Satz 2: „Die Vermögensübertragung darf erst eingetragen werden, wenn der Treuhänder dem Gericht anzeigt, daß er im Besitz des Entgelts ist.“
  * § 236 Abs 5: „Der die Vermögensübertragung genehmigende Bescheid der Versicherungsaufsichtsbehörde ist zum Firmenbuch einzureichen.“
* **§ 237 AktG:**
  * § 237 Abs 1 Satz 1: „Eine Übertragung des ganzen Gesellschaftsvermögens einer Aktiengesellschaft, die nicht unter den neunten Teil dieses Gesetzes und die §§ 235 und 236 fällt, ist nur auf Grund eines Beschlusses der Hauptversammlung zulässig.“
  * § 237 Abs 1 Satz 2: „Der Beschluß bedarf einer Mehrheit, die mindestens drei Viertel des bei der Beschlußfassung vertretenen Grundkapitals umfaßt; die Satzung kann diese Mehrheit durch eine größere Kapitalmehrheit ersetzen und noch andere Erfordernisse aufstellen.“
  * § 237 Abs 2: „Der Vertrag, durch den sich die Gesellschaft zur Vermögensübertragung verpflichtet, bedarf der notariellen Beurkundung.“
  * § 237 Abs 3 Satz 1: „Wird aus Anlaß der Übertragung des Gesellschaftsvermögens die Auflösung der Gesellschaft beschlossen, so gelten die §§ 205 bis 214; die Abwickler sind zu den Geschäften und Rechtshandlungen befugt, die die Ausführung der beschlossenen Maßregel mit sich bringt.“
  * § 237 Abs 3 Satz 2: „Der Anmeldung der Auflösung der Gesellschaft ist der Vertrag in Ausfertigung oder öffentlich beglaubigter Abschrift beizufügen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 25. Dezember 2026, Justiz: Rechtssätze zu § 235 (2), § 236 (1), § 237 (3), alle gelesen; Suchworte ‚Übertragung des ganzen Gesellschaftsvermögens‘ (Rechtssätze 0, Entscheidungstexte 2) und ‚Holzmüller‘ (Rechtssätze 2, Entscheidungstexte 12). VwGH und VfGH zu §§ 235 und 237 (Review, 25. Dezember 2026): keine Treffer; zu § 236 nicht abgefragt.

* § 237, OGH **RS0103746** (`ECLI:AT:OGH0002:1996:RS0103746`, 1Ob566/95): »dabei reicht es aus, wenn der wesentliche Teil dieser Vermögensaktiven erfaßt ist.« Gerechnet (`erfasst237`, Sicht `rechtsprechung`).
* § 237, OGH **RS0132063** (`ECLI:AT:OGH0002:2018:RS0132063`, 6Ob38/18h): »Mit „Übertragung“ ist nicht erst die (sachenrechtliche) Verfügung, sondern bereits das Verpflichtungsgeschäft, also der Veräußerungsvertrag gemeint.« Die Zustimmung der Hauptversammlung ist nach demselben Rechtssatz Voraussetzung der Wirksamkeit. Gerechnet (`wirksam237`).
* § 237, OGH **RS0132064** (`ECLI:AT:OGH0002:2018:RS0132064`, 6Ob38/18h): »§ 237 AktG ist bei der GmbH analog anzuwenden.« Betrifft die GmbH, hier nicht gerechnet.
* §§ 235, 236, OGH **RS0049491** (`ECLI:AT:OGH0002:1986:RS0049491`, 6Ob1/86): Die Vorschriften über die Vermögensübertragung auf Gebietskörperschaften und Versicherungsvereine sind keine Grundlage für die analoge Anwendung der Verschmelzungsvorschriften auf Sacheinlagen nach dem StruktVG. Nicht gerechnet.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Gemeindeverband (§ 235 Abs 1):** Der Text nennt ‚den Bund, ein Bundesland oder eine Gemeinde‘; ein Gemeindeverband ist nicht genannt (‚nicht geregelt‘).
* **Wirkungen (§ 235 Abs 4, § 236 Abs 2):** Von den Wirkungen des § 225a Abs 3 sind Z 1, 2 und 4 genannt, nicht Z 3 (Aktienerwerb): für Z 3 ‚nicht geregelt‘.
* **Ganzes Vermögen (§ 237 Abs 1):** Der Wortlaut spricht vom ‚ganzen Gesellschaftsvermögen‘; die Rechtsprechung lässt den wesentlichen Teil genügen (`erfasst237`).

## Befunde

* **Auf Staat oder Gemeinde (`uebertragung235`):** Eine Aktiengesellschaft kann ihr gesamtes Vermögen ohne Abwicklung auf den Bund, ein Land oder eine Gemeinde übertragen; alles geht auf einmal über (Gesamtrechtsnachfolge), die Gesellschaft erlischt mit der Eintragung.
* **Auf einen Versicherungsverein (`uebertragung236`):** Nur eine Versicherungs-AG, als Ganzes und nicht auf einen kleinen Verein. Die Mitglieder beschließen mit drei Vierteln der **abgegebenen Stimmen** (`beschluss236`); ein Treuhänder muss das Entgelt haben, bevor eingetragen wird (`eintragbar236`).
* **In anderer Weise (§ 237):** Wer das ganze Vermögen verkauft (nach der Rechtsprechung auch den wesentlichen Teil), braucht den Beschluss der Hauptversammlung mit drei Vierteln des vertretenen Kapitals und einen notariell beurkundeten Vertrag.

**Zum Inhalt des Übertragungsvertrags (§ 235 Abs 2 Satz 2):** Gerechnet wird nur, dass § 220 Abs 2 sinngemäß gilt (`verweisung235`); den Inhalt selbst rechnet das Modul zum Verschmelzungsvertrag.

**Annahmen:** (1) Die Stimmenmehrheit des § 121 Abs 2 kommt beim Beschluss nach § 237 zur Kapitalmehrheit hinzu (wie bei `AktG.Kapitalerhoehung149`). (2) Was ‚wesentlich‘ ist, ist eine Wertung.

## Nicht modelliert

* @nicht-modelliert p235/abs3/satz2: Anmeldepflicht des Vorstands beim Gericht des Sitzes; Ordnungsvorschrift ohne Rechtsfolge.
* @nicht-modelliert p235/abs4/satz3: Ersetzung der übernehmenden Gesellschaft durch die Gebietskörperschaft; reine Textanpassung.
* @nicht-modelliert p236/abs2/satz3: Ersetzung der Hauptversammlung durch das oberste Organ; reine Textanpassung.
* @nicht-modelliert p236/abs2/satz4: Ersetzung des Umtauschverhältnisses durch das Entgelt; reine Textanpassung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 235, 236, 237 AktG, OGH RS0103746, RS0132063 | `verweisung235_beispiele`, `beschluss236_stimmen`, `erfasst237_sichten`, `wirksam237_sichten`

namespace AustrianLawLean.AktG.Vermoegensuebertragung235

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (notwendigeBedingung)
open AustrianLawLean.AktG.GruenderFirma (seit)
open AustrianLawLean.AktG.Kapitalerhoehung149 (Kapitalmehrheit nurGroesser mehrheit149)

/-- Inkrafttreten der Fassung des § 235. -/
def ab235 : Datum := ⟨1996, 7, 1⟩

/-- Inkrafttreten der gelesenen Fassungen der §§ 236 und 237. -/
def ab236 : Datum := ⟨2009, 8, 1⟩

/-! ## Auf eine Gebietskörperschaft (§ 235) -/

/-- Wer das Vermögen übernehmen soll. -/
inductive Empfaenger235 where
  | bund
  | bundesland
  | gemeinde
  | gemeindeverband
  | andere
  deriving DecidableEq, Repr

/-- **§ 235 Abs 1:** Kann eine Aktiengesellschaft ihr Vermögen im Weg der Gesamtrechtsnachfolge auf diesen Empfänger übertragen? Auf Bund, Land, Gemeinde
    `besteht`; für andere sagt Abs 1 nichts.
    * @key p235/abs1 -/
def uebertragung235 (tag : Datum) (e : Empfaenger235) : Option Ausgang :=
  seit ab235 tag (match e with
    | .bund | .bundesland | .gemeinde => .besteht
    | .gemeindeverband | .andere => .nichtGeregelt)

/-- **§ 235 Abs 2 Satz 1:** Liegt die Grundlage vor? Der Vorstand ‚hat‘ einen Übertragungsvertrag abzuschließen **oder** einen schriftlichen Entwurf
    aufzustellen: ohne beides `ausgeschlossen` (Pflicht nicht erfüllt), sonst ‚nicht geregelt‘.
    * @key p235/abs2/satz1 -/
def grundlage235 (tag : Datum) (vertragAbgeschlossen schriftlicherEntwurf : Bool) : Option Ausgang :=
  seit ab235 tag (notwendigeBedingung (Wertung.ofBool (vertragAbgeschlossen || schriftlicherEntwurf)))

/-- Die Vorschriften, die § 235 und § 236 Abs 2 nennen oder nicht nennen (§§ 220 bis 233, ohne die Wirkungen der Eintragung). -/
inductive Vorschrift235 where
  | p220abs1 | p220abs2 | p220abs3 | p220uebrige | p220a | p220b | p220c | p221 | p221a | p222 | p223 | p224
  | p225abs1satz1 | p225abs1satz2 | p225abs2satz1und2 | p225abs2uebrige | p225abs3 | p225aabs1satz1 | p225aabs1satz2 | p225aabs2 | p225aabs4
  | p225b | p225cBis225d | p225eAbs3Satz2 | p225eUebrige | p225fBis225m | p226 | p227 | p228 | p229 | p230 | p231 | p232 | p233
  deriving DecidableEq, Repr

/-- **§ 235 Abs 2 Satz 2, Abs 3 Satz 1 und Abs 4 Satz 2:** Gilt die Vorschrift sinngemäß? Genannt sind: § 220 Abs 2 (Inhalt des Vertrags), § 220 Abs 3,
    §§ 220a bis 221a, § 222, § 225 Abs 1 zweiter Satz und Abs 2 erster und zweiter Satz, § 225a Abs 1 zweiter Satz, §§ 225b bis 226 ohne § 225e Abs 3
    zweiter Satz, §§ 227, 228, § 230 und § 232. Der ausgenommene Satz ist `ausgeschlossen`, alles andere ‚nicht geregelt‘.
    * @key p235/abs2/satz2
    * @key p235/abs3/satz1
    * @key p235/abs4/satz2 -/
def verweisung235 (tag : Datum) (v : Vorschrift235) : Option Ausgang :=
  seit ab235 tag (match v with
    | .p220abs2 | .p220abs3 | .p220a | .p220b | .p220c | .p221 | .p221a | .p222 | .p225abs1satz2 | .p225abs2satz1und2 | .p225aabs1satz2 | .p225b
    | .p225cBis225d | .p225eUebrige | .p225fBis225m | .p226 | .p227 | .p228 | .p230 | .p232 => .besteht
    | .p225eAbs3Satz2 => .ausgeschlossen
    | _ => .nichtGeregelt)

/-- Die Wirkungen des § 225a Abs 3 Z 1 bis 4 (Vermögen samt Schulden, Erlöschen, Aktienerwerb, Heilung des Formmangels). -/
inductive Wirkung225a235 where
  | vermoegenSamtSchulden
  | erloeschen
  | aktienerwerb
  | formmangelGeheilt
  deriving DecidableEq, Repr

/-- **§ 235 Abs 4 Satz 1:** Tritt diese Wirkung am Tag `tag` ein? Ab der Eintragung bei der übertragenden Gesellschaft die Wirkungen der Z 1, 2 und 4
    des § 225a Abs 3; der Aktienerwerb (Z 3) ist nicht genannt, und vor der Eintragung sagt der Satz nichts.
    * @key p235/abs4/satz1 -/
def wirkung235 (eintragung : Option Datum) (tag : Datum) (w : Wirkung225a235) : Option Ausgang :=
  seit ab235 tag (match eintragung with
    | none => .nichtGeregelt
    | some e => if Datum.lt tag e then .nichtGeregelt
      else match w with | .aktienerwerb => .nichtGeregelt | _ => .besteht)

/-! ## Auf einen Versicherungsverein auf Gegenseitigkeit (§ 236) -/

/-- **§ 236 Abs 1 und Abs 2 Satz 2:** Kann das Vermögen auf den Verein übertragen werden? Nur eine AG mit Versicherungsgeschäften und nur als Ganzes,
    sonst ‚nicht geregelt‘; ein kleiner Versicherungsverein darf es nicht sein (`ausgeschlossen`).
    * @key p236/abs1
    * @key p236/abs2/satz2 -/
def uebertragung236 (tag : Datum) (betreibtVersicherung alsGanzes empfaengerVerein kleinerVerein : Bool) : Option Ausgang :=
  seit ab236 tag (if !(betreibtVersicherung && alsGanzes && empfaengerVerein) then .nichtGeregelt
    else if kleinerVerein then .ausgeschlossen else .besteht)

/-- **§ 236 Abs 2 Satz 1:** Gilt die Vorschrift sinngemäß? §§ 220 bis 222, § 225 Abs 1, Abs 2 erster und zweiter Satz und Abs 3, § 225a Abs 1, §§ 225b
    bis 230 ohne § 225e Abs 3 zweiter Satz und § 232; anderes ‚nicht geregelt‘. Die Wirkungen des § 225a Abs 3 siehe `wirkung236`.
    * @key p236/abs2/satz1 -/
def verweisung236 (tag : Datum) (v : Vorschrift235) : Option Ausgang :=
  seit ab236 tag (match v with
    | .p223 | .p224 | .p225abs2uebrige | .p225aabs2 | .p225aabs4 | .p231 | .p233 => .nichtGeregelt
    | .p225eAbs3Satz2 => .ausgeschlossen
    | _ => .besteht)

/-- **§ 236 Abs 2 Satz 1 mit § 225a Abs 3 Z 1, 2 und 4:** Die Wirkungen der Eintragung; der Aktienerwerb (Z 3) ist nicht genannt.
    * @key p236/abs2/satz1 -/
def wirkung236 (eintragung : Option Datum) (tag : Datum) (w : Wirkung225a235) : Option Ausgang :=
  seit ab236 tag (match eintragung with
    | none => .nichtGeregelt
    | some e => if Datum.lt tag e then .nichtGeregelt
      else match w with | .aktienerwerb => .nichtGeregelt | _ => .besteht)

/-- **§ 236 Abs 3:** Ist der Beschluss der obersten Vertretung des Vereins gefasst? Mindestens drei Viertel der **abgegebenen Stimmen**; die Satzung kann
    nur eine größere Mehrheit festsetzen (eine kleinere oder unmögliche ist unbeachtlich) und weitere Erfordernisse aufstellen.
    Mehr Ja-Stimmen als abgegebene: `none`.
    * @key p236/abs3/satz1
    * @key p236/abs3/satz2 -/
def beschluss236 (tag : Datum) (satzung : Option (Nat × Nat)) (ja abgegeben : Nat) (weitereErfordernisse : Wertung) : Option Wertung :=
  if abgegeben < ja then none else seit ab236 tag (
    let groesser := match satzung with
      | some (z, n) => if n ≠ 0 && z ≤ n && 3 * n ≤ 4 * z then some (z, n) else none
      | none => none
    let (z, n) := groesser.getD (3, 4)
    Wertung.und (Wertung.ofBool (decide (0 < abgegeben) && decide (z * abgegeben ≤ n * ja))) weitereErfordernisse)

/-- **§ 236 Abs 4:** Darf die Übertragung eingetragen werden? Die Gesellschaft ‚hat einen Treuhänder zu bestellen‘; die Eintragung darf ‚erst‘ erfolgen,
    wenn er dem Gericht den Besitz des Entgelts anzeigt: ohne Bestellung oder Anzeige `ausgeschlossen`.
    * @key p236/abs4/satz1
    * @key p236/abs4/satz2 -/
def eintragbar236 (tag : Datum) (treuhaenderBestellt besitzAngezeigt : Bool) : Option Ausgang :=
  seit ab236 tag (notwendigeBedingung (Wertung.ofBool (treuhaenderBestellt && besitzAngezeigt)))

/-- **§ 236 Abs 5:** Ist der genehmigende Bescheid der Versicherungsaufsichtsbehörde zum Firmenbuch eingereicht? Er ‚ist einzureichen‘: ohne Einreichung
    `ausgeschlossen` (Pflicht nicht erfüllt), sonst ‚nicht geregelt‘.
    * @key p236/abs5 -/
def bescheidEingereicht236 (tag : Datum) (eingereicht : Bool) : Option Ausgang :=
  seit ab236 tag (notwendigeBedingung (Wertung.ofBool eingereicht))

/-! ## In anderer Weise (§ 237) -/

/-- Wortlaut oder Rechtsprechung. -/
inductive Sicht237 where
  | wortlaut
  | rechtsprechung
  deriving DecidableEq, Repr

/-- **§ 237 Abs 1 Satz 1:** Bedarf die Übertragung eines Beschlusses der Hauptversammlung? Nicht, wenn sie unter den neunten Teil oder die §§ 235, 236
    fällt (‚nicht geregelt‘). Beim ganzen Vermögen ja; bei einem Teil sagt der Wortlaut nichts, nach RS0103746 genügt der wesentliche Teil der Aktiven.
    * @key p237/abs1/satz1 -/
def erfasst237 (tag : Datum) (s : Sicht237) (unterSonderregel ganzesVermoegen : Bool) (wesentlicherTeil : Wertung) : Option Ausgang :=
  seit ab236 tag (if unterSonderregel then .nichtGeregelt
    else if ganzesVermoegen then .besteht
    else match s with
      | .wortlaut => .nichtGeregelt
      | .rechtsprechung => (match wesentlicherTeil with | .ja => .besteht | .nein => .nichtGeregelt | .offen => .offen))

/-- **§ 237 Abs 1 Satz 2:** Ist der Beschluss gefasst? Drei Viertel des vertretenen Kapitals, die Satzung kann nur eine größere Kapitalmehrheit und
    weitere Erfordernisse festsetzen; dazu die einfache Stimmenmehrheit (wie `Kapitalerhoehung149.mehrheit149`). Mehr Ja-Kapital als vertreten: innen
    `none`.
    * @key p237/abs1/satz2 -/
def beschluss237 (tag : Datum) (satzung : Kapitalmehrheit) (ja nein jaKapital vertreten : Nat) (weitereErfordernisse : Wertung) : Option (Option Wertung) :=
  seit ab236 tag (if vertreten < jaKapital then none
    else (mehrheit149 (nurGroesser satzung) ja nein jaKapital vertreten).map (Wertung.und weitereErfordernisse))

/-- **§ 237 Abs 2:** Bedarf der Verpflichtungsvertrag der notariellen Beurkundung? Ohne sie `ausgeschlossen` (nicht formgerecht), mit ihr ‚nicht
    geregelt‘.
    * @key p237/abs2 -/
def form237 (tag : Datum) (notariellBeurkundet : Bool) : Option Ausgang :=
  seit ab236 tag (notwendigeBedingung (Wertung.ofBool notariellBeurkundet))

/-- **§ 237 Abs 1 (Wirksamkeit):** Ist der Vertrag ohne Zustimmung unwirksam? Nach dem Wortlaut ‚zulässig nur auf Grund eines Beschlusses‘, die Wirkung
    auf den Vertrag nennt er nicht (`offen`); nach RS0132063 ist die Zustimmung Voraussetzung der Wirksamkeit. Mit Zustimmung sagt das nichts
    (‚nicht geregelt‘).
    * @key p237/abs1/satz1 -/
def wirksam237 (tag : Datum) (s : Sicht237) (zugestimmt : Bool) : Option Ausgang :=
  seit ab236 tag (if zugestimmt then .nichtGeregelt
    else match s with | .wortlaut => .offen | .rechtsprechung => .ausgeschlossen)

/-- Was nach § 237 Abs 3 gilt, wenn die Auflösung beschlossen wird. -/
structure Auflage237 where
  /-- Gelten die §§ 205 bis 214? -/
  abwicklung : Ausgang
  /-- Sind die Abwickler zu den Geschäften der Ausführung befugt? -/
  befugnisZurAusfuehrung : Ausgang
  deriving DecidableEq, Repr

/-- **§ 237 Abs 3 Satz 1:** Wird aus Anlass der Übertragung die Auflösung beschlossen, gelten die §§ 205 bis 214 und die Abwickler sind zu den Geschäften
    der Ausführung befugt; sonst sagt der Satz nichts.
    * @key p237/abs3/satz1 -/
def aufloesungsFolge237 (tag : Datum) (aufloesungBeschlossen : Bool) : Option Auflage237 :=
  seit ab236 tag (if aufloesungBeschlossen then ⟨.besteht, .besteht⟩ else ⟨.nichtGeregelt, .nichtGeregelt⟩)

/-- **§ 237 Abs 3 Satz 2:** Ist der Anmeldung der Auflösung der Vertrag richtig beigefügt? In Ausfertigung **oder** öffentlich beglaubigter Abschrift;
    ohne beides `ausgeschlossen`, sonst ‚nicht geregelt‘.
    * @key p237/abs3/satz2 -/
def vertragBeigefuegt237 (tag : Datum) (ausfertigung beglaubigteAbschrift : Bool) : Option Ausgang :=
  seit ab236 tag (notwendigeBedingung (Wertung.ofBool (ausfertigung || beglaubigteAbschrift)))

/-! ## Sätze -/

/-- Bund, Land und Gemeinde ja; Gemeindeverband ‚nicht geregelt‘; vor dem 1. Juli 1996 keine Antwort. -/
theorem uebertragung235_beispiele :
    uebertragung235 ⟨2026, 1, 1⟩ .bund = some .besteht ∧ uebertragung235 ⟨2026, 1, 1⟩ .bundesland = some .besteht ∧
      uebertragung235 ⟨2026, 1, 1⟩ .gemeinde = some .besteht ∧ uebertragung235 ⟨2026, 1, 1⟩ .gemeindeverband = some .nichtGeregelt ∧
      uebertragung235 ⟨1996, 6, 30⟩ .bund = none ∧ uebertragung235 ⟨1996, 7, 1⟩ .bund = some .besteht ∧
      grundlage235 ⟨2026, 1, 1⟩ false false = some .ausgeschlossen ∧ grundlage235 ⟨2026, 1, 1⟩ false true = some .nichtGeregelt ∧
      grundlage235 ⟨2026, 1, 1⟩ true false = some .nichtGeregelt := by decide

/-- Verweisliste: § 225a Abs 1 zweiter Satz ja, erster Satz nicht; § 227 und § 228 ja, § 229 und § 231 nicht; der ausgenommene Satz des § 225e. -/
theorem verweisung235_beispiele :
    verweisung235 ⟨2026, 1, 1⟩ .p225aabs1satz2 = some .besteht ∧ verweisung235 ⟨2026, 1, 1⟩ .p225aabs1satz1 = some .nichtGeregelt ∧
      verweisung235 ⟨2026, 1, 1⟩ .p225eAbs3Satz2 = some .ausgeschlossen ∧ verweisung235 ⟨2026, 1, 1⟩ .p226 = some .besteht ∧
      verweisung235 ⟨2026, 1, 1⟩ .p231 = some .nichtGeregelt ∧ verweisung235 ⟨2026, 1, 1⟩ .p225abs3 = some .nichtGeregelt ∧
      verweisung236 ⟨2026, 1, 1⟩ .p225abs3 = some .besteht ∧ verweisung236 ⟨2026, 1, 1⟩ .p229 = some .besteht ∧
      verweisung236 ⟨2026, 1, 1⟩ .p231 = some .nichtGeregelt ∧ verweisung236 ⟨2026, 1, 1⟩ .p223 = some .nichtGeregelt ∧ verweisung236 ⟨2026, 1, 1⟩ .p225aabs2 = some .nichtGeregelt := by decide

/-- Wirkungen ab der Eintragung, ohne den Aktienerwerb. -/
theorem wirkung235_beispiele :
    wirkung235 (some ⟨2026, 5, 4⟩) ⟨2026, 5, 4⟩ .vermoegenSamtSchulden = some .besteht ∧
      wirkung235 (some ⟨2026, 5, 4⟩) ⟨2026, 5, 4⟩ .erloeschen = some .besteht ∧
      wirkung235 (some ⟨2026, 5, 4⟩) ⟨2026, 5, 4⟩ .formmangelGeheilt = some .besteht ∧
      wirkung235 (some ⟨2026, 5, 4⟩) ⟨2026, 5, 4⟩ .aktienerwerb = some .nichtGeregelt ∧
      wirkung235 (some ⟨2026, 5, 4⟩) ⟨2026, 5, 3⟩ .erloeschen = some .nichtGeregelt ∧
      wirkung235 none ⟨2026, 5, 4⟩ .erloeschen = some .nichtGeregelt ∧
      wirkung236 (some ⟨2026, 5, 4⟩) ⟨2026, 5, 4⟩ .aktienerwerb = some .nichtGeregelt ∧
      wirkung236 (some ⟨2026, 5, 4⟩) ⟨2026, 5, 4⟩ .erloeschen = some .besteht := by decide

/-- Versicherungsverein: nur Versicherungs-AG, als Ganzes, kein kleiner Verein. -/
theorem uebertragung236_beispiele :
    uebertragung236 ⟨2026, 1, 1⟩ true true true false = some .besteht ∧ uebertragung236 ⟨2026, 1, 1⟩ true true true true = some .ausgeschlossen ∧
      uebertragung236 ⟨2026, 1, 1⟩ false true true false = some .nichtGeregelt ∧
      uebertragung236 ⟨2026, 1, 1⟩ true false true false = some .nichtGeregelt ∧
      uebertragung236 ⟨2009, 7, 31⟩ true true true false = none ∧ eintragbar236 ⟨2026, 1, 1⟩ true false = some .ausgeschlossen ∧
      eintragbar236 ⟨2026, 1, 1⟩ true true = some .nichtGeregelt ∧ eintragbar236 ⟨2026, 1, 1⟩ false true = some .ausgeschlossen := by decide

/-- Drei Viertel der abgegebenen Stimmen (genau reicht), eine kleinere Satzungsklausel zählt nicht, eine größere schon. -/
theorem beschluss236_stimmen :
    beschluss236 ⟨2026, 1, 1⟩ none 75 100 .ja = some .ja ∧ beschluss236 ⟨2026, 1, 1⟩ none 74 100 .ja = some .nein ∧
      beschluss236 ⟨2026, 1, 1⟩ (some (1, 2)) 74 100 .ja = some .nein ∧ beschluss236 ⟨2026, 1, 1⟩ (some (9, 10)) 89 100 .ja = some .nein ∧
      beschluss236 ⟨2026, 1, 1⟩ (some (9, 10)) 90 100 .ja = some .ja ∧ beschluss236 ⟨2026, 1, 1⟩ none 0 0 .ja = some .nein ∧
      beschluss236 ⟨2026, 1, 1⟩ none 75 100 .offen = some .offen := by decide

/-- Der wesentliche Teil zählt nur nach der Rechtsprechung. -/
theorem erfasst237_sichten :
    erfasst237 ⟨2026, 1, 1⟩ .wortlaut false false .ja = some .nichtGeregelt ∧ erfasst237 ⟨2026, 1, 1⟩ .rechtsprechung false false .ja = some .besteht ∧
      erfasst237 ⟨2026, 1, 1⟩ .rechtsprechung false false .offen = some .offen ∧
      erfasst237 ⟨2026, 1, 1⟩ .rechtsprechung false false .nein = some .nichtGeregelt ∧
      erfasst237 ⟨2026, 1, 1⟩ .wortlaut false true .nein = some .besteht ∧
      erfasst237 ⟨2026, 1, 1⟩ .rechtsprechung true true .ja = some .nichtGeregelt := by decide

/-- Ohne Zustimmung: nach dem Wortlaut offen, nach dem OGH unwirksam. -/
theorem wirksam237_sichten :
    wirksam237 ⟨2026, 1, 1⟩ .wortlaut false = some .offen ∧ wirksam237 ⟨2026, 1, 1⟩ .rechtsprechung false = some .ausgeschlossen ∧
      wirksam237 ⟨2026, 1, 1⟩ .rechtsprechung true = some .nichtGeregelt ∧ form237 ⟨2026, 1, 1⟩ false = some .ausgeschlossen ∧
      form237 ⟨2026, 1, 1⟩ true = some .nichtGeregelt := by decide

/-- Beschluss: genau drei Viertel des Kapitals genügt bei Stimmenmehrheit. -/
theorem beschluss237_beispiele :
    beschluss237 ⟨2026, 1, 1⟩ .gesetzlich 2 1 75 100 .ja = some (some .ja) ∧ beschluss237 ⟨2026, 1, 1⟩ .gesetzlich 2 1 74 100 .ja = some (some .nein) ∧
      beschluss237 ⟨2026, 1, 1⟩ .einfach 2 1 74 100 .ja = some (some .nein) ∧ beschluss237 ⟨2026, 1, 1⟩ .gesetzlich 1 2 75 100 .ja = some (some .nein) ∧
      (aufloesungsFolge237 ⟨2026, 1, 1⟩ true).map Auflage237.abwicklung = some .besteht ∧
      (aufloesungsFolge237 ⟨2026, 1, 1⟩ false).map Auflage237.abwicklung = some .nichtGeregelt ∧
      vertragBeigefuegt237 ⟨2026, 1, 1⟩ false false = some .ausgeschlossen ∧ vertragBeigefuegt237 ⟨2026, 1, 1⟩ false true = some .nichtGeregelt ∧
      vertragBeigefuegt237 ⟨2026, 1, 1⟩ true false = some .nichtGeregelt := by decide

/-- § 235 antwortet ab 1. Juli 1996, die §§ 236 und 237 ab 1. August 2009; je der erste Tag und der Vortag. -/
theorem stichtage235_grenzen :
    grundlage235 ⟨1996, 7, 1⟩ true false = some .nichtGeregelt ∧ grundlage235 ⟨1996, 6, 30⟩ true false = none ∧
      (verweisung235 ⟨1996, 7, 1⟩ .p222).isSome = true ∧ verweisung235 ⟨1996, 6, 30⟩ .p222 = none ∧
      (wirkung235 none ⟨1996, 7, 1⟩ .erloeschen).isSome = true ∧ wirkung235 none ⟨1996, 6, 30⟩ .erloeschen = none ∧
      verweisung236 ⟨2009, 8, 1⟩ .p222 = some .besteht ∧ verweisung236 ⟨2009, 7, 31⟩ .p222 = none ∧
      wirkung236 (some ⟨2009, 8, 1⟩) ⟨2009, 8, 1⟩ .erloeschen = some .besteht ∧ wirkung236 (some ⟨2026, 5, 4⟩) ⟨2026, 5, 5⟩ .erloeschen = some .besteht ∧
      wirkung236 (some ⟨2026, 5, 4⟩) ⟨2026, 5, 3⟩ .erloeschen = some .nichtGeregelt ∧ wirkung236 none ⟨2009, 7, 31⟩ .erloeschen = none ∧
      beschluss236 ⟨2009, 8, 1⟩ none 3 4 .ja = some .ja ∧ beschluss236 ⟨2009, 7, 31⟩ none 3 4 .ja = none ∧
      (beschluss237 ⟨2009, 7, 31⟩ .gesetzlich 100 0 100 100 .ja).isSome = false ∧ form237 ⟨2009, 7, 31⟩ true = none ∧
      wirksam237 ⟨2009, 7, 31⟩ .wortlaut true = none ∧ aufloesungsFolge237 ⟨2009, 7, 31⟩ true = none ∧
      vertragBeigefuegt237 ⟨2009, 7, 31⟩ true true = none ∧ eintragbar236 ⟨2009, 7, 31⟩ true true = none ∧
      erfasst237 ⟨2009, 7, 31⟩ .wortlaut false true .ja = none := by decide

/-- Unmögliche Zahlen (mehr Ja als abgegeben bzw. vertreten) ergeben keine Antwort; ohne eingereichten Bescheid ist die Pflicht nicht erfüllt. -/
theorem unmoeglich235_grenzen :
    beschluss236 ⟨2026, 1, 1⟩ none 101 100 .ja = none ∧ beschluss236 ⟨2026, 1, 1⟩ none 100 100 .ja = some .ja ∧
      beschluss237 ⟨2026, 1, 1⟩ .gesetzlich 2 1 101 100 .ja = some none ∧ beschluss237 ⟨2026, 1, 1⟩ .gesetzlich 2 1 100 100 .ja = some (some .ja) ∧
      beschluss237 ⟨2026, 1, 1⟩ .gesetzlich 2 1 200 100 .ja = some none ∧
      bescheidEingereicht236 ⟨2026, 1, 1⟩ false = some .ausgeschlossen ∧ bescheidEingereicht236 ⟨2026, 1, 1⟩ true = some .nichtGeregelt ∧
      bescheidEingereicht236 ⟨2009, 7, 31⟩ true = none := by decide

/-- Nur eine größere Mehrheit zählt: Einstimmigkeit bindet, zwei Drittel sind unbeachtlich; eine einzige abgegebene Stimme genügt. -/
theorem satzungsmehrheit236_grenzen :
    beschluss236 ⟨2026, 1, 1⟩ (some (1, 1)) 80 100 .ja = some .nein ∧ beschluss236 ⟨2026, 1, 1⟩ (some (1, 1)) 100 100 .ja = some .ja ∧
      beschluss236 ⟨2026, 1, 1⟩ (some (2, 3)) 70 100 .ja = some .nein ∧ beschluss236 ⟨2026, 1, 1⟩ (some (4, 5)) 79 100 .ja = some .nein ∧
      beschluss236 ⟨2026, 1, 1⟩ none 1 1 .ja = some .ja := by decide

end AustrianLawLean.AktG.Vermoegensuebertragung235
