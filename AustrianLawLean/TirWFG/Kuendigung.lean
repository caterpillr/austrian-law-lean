import AustrianLawLean.Grundlagen.Fristende

/-!
# Tiroler Wohnbauförderungsgesetz 1991: Kündigung, Fälligstellung, Einstellung der Zuschüsse (§§ 23, 24, 45 TWFG 1991)

Fassung: RIS, Landesrecht Tirol, Wohnbauförderungsgesetz 1991 (Gesetzesnummer 20000205), Fassung vom 24. Dezember 2026:
§ 23 (`LTI40045115`, in Kraft seit 1. Jänner 2021), § 24 (`LTI40033771`, seit 1. Juli 2012), § 45 (`LTI40040209`).
Frühere Fassung des § 23 (`LTI40043300`, gelesen mit Stichtag 31. Dezember 2020). Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Zitate (wörtlich, Auszüge in „…“):
* **§ 23 Abs 1:** „Der Förderungskredit ist unter Einhaltung einer Kündigungsfrist von mindestens sechs Monaten zu kündigen, wenn der
  Förderungswerber a) nach schriftlicher Mahnung trotz Gewährung einer angemessenen Frist seinen Zahlungsverpflichtungen hinsichtlich des
  Förderungskredits oder sonstiger zur Finanzierung des Vorhabens aufgenommener Kredite nicht vollständig nachkommt“.
* **§ 23 Abs 2 lit a:** „die zur Benützung durch den Eigentümer bestimmte Wohnung weder von diesem noch von ihm nahestehenden Personen zur
  Befriedigung ihres regelmäßigen Wohnbedürfnisses verwendet wird, außer der Wohnungsinhaber ist wegen Krankheit, zu Kur- oder
  Unterrichtszwecken, aus zwingenden beruflichen oder sonstigen wichtigen Gründen vorübergehend abwesend“.
* **§ 23 Abs 2 lit h:** „der Förderungswerber Wohnungen an nicht begünstigte Personen überlässt; die Kündigung ist nur auszusprechen, wenn sie
  dem Förderungswerber schriftlich angedroht wurde und wenn innerhalb von sechs Monaten ab der Androhung der Förderungswerber das
  Mietverhältnis nicht gekündigt hat.“
* **§ 23 Abs 5:** „Der Förderungskredit kann ohne vorangegangene Kündigung sofort fällig gestellt und zurückgefordert werden, wenn“ eine der
  Lagen der lit a bis c vorliegt. **Abs 6:** „Von einer Kündigung nach Abs. 1 lit. a und von einer Fälligstellung nach Abs. 5 lit. b kann
  abgesehen werden, wenn dadurch schutzwürdige Interessen von Wohnungsinhabern oder künftigen Wohnungseigentümern gefährdet würden.“
* **§ 24 Abs 1:** „Annuitäten-, Zinsen- und sonstige Zuschüsse sind einzustellen und vom Zeitpunkt des Eintrittes des Einstellungsgrundes
  an unter sinngemäßer Anwendung des § 23 Abs. 4 zurückzufordern“.
* **§ 45 Abs 9 (Auszug):** die Bestimmungen „§ 23 Abs. 4, 5 und 6“ sind auch auf Vorhaben anzuwenden, für die nach den Wohnbauförderungsgesetzen
  1954, 1968, 1984, dem Wohnhaussanierungsgesetz oder dem Gesetz über den Tiroler Landeswohnbaufonds gefördert wurde.

## Geltungsbeginn

Die Funktionen zur Kündigung (§ 23 Abs 1, 2, 5) nehmen den Tag, an dem der Grund eintritt, als `stichtag` und antworten vor dem
1. Jänner 2021 mit `none`: § 23 Abs 2 lit h lautete damals nur „der Förderungswerber Wohnungen an nicht begünstigte Personen überläßt“, ohne
Androhung und Sechsmonatsfrist. § 24 gilt in dieser Fassung seit 1. Juli 2012. Für Förderungen nach den früheren Gesetzen (`Recht.frueher`)
sagt das Modell zu § 23 Abs 1 und 2 nichts (§ 45 Abs 9 nennt sie nicht), zu Abs 4 bis 6 gelten die neuen Regeln.

## Rechtsprechung

Abgefragt am 24. Dezember 2026: `ris.py judikatur` mit ‚Wohnbauförderungsgesetz Tirol Kündigung Förderungskredit‘ und ‚Wohnbauförderung Tirol 1991
Förderungsdarlehen Kündigung‘ (Justiz, Rechtssätze: kein Treffer) sowie ‚Tiroler Wohnbauförderungsgesetz Kündigung‘ (Justiz, Entscheidungstexte:
zwei Treffer, OGH 27. 6. 2017, 5 Ob 183/16x, und 20. 7. 2017, 5 Ob 217/16x). Sie betreffen Klauseln zur Kündigung eines
Nutzungsvertrags nach dem Mietrechtsgesetz, nicht die Kündigung des Förderungskredits. Keine Entscheidung zu § 23 oder § 24 gefunden.

## Lesarten

* **Die Gründe des Abs 1 und 2 sind eine Pflicht** („ist … zu kündigen“), Abs 5 eine Befugnis („kann“), Abs 6 eine Befugnis, davon abzusehen.
* **„innerhalb von sechs Monaten ab der Androhung“** (Abs 2 lit c und h): Die Frist endet nach Monaten (§ 902 Abs 2 ABGB, analog), ein Ende auf
  Samstag, Sonntag oder Feiertag verschiebt sich nach der Zivilrechtsregel (`Regel.zivilrecht`); ist die Notifikation des Karfreitags offen, kann
  das Ergebnis `offen` sein. Ob die Zivilrechtsregel für diese Frist gilt, sagt der Text nicht.
* **Die Aufzählung in Abs 2 lit a** („sonstigen wichtigen Gründen“) ist offen: Ob ein Grund wichtig ist, gibt der Aufrufer als Wertung an.
* **Abs 2 lit c:** Die Androhung und die Sechsmonatsfrist stehen nur beim Satzteil „bei Mietwohnungen“; bei Eigentum gilt die Kündigung
  ohne sie.
* **Abs 6:** Ist die Gefährdung nicht entschieden, ist offen, ob das Land absehen darf.

## Befunde

* **Ein Mieter kann die Kündigung bei der Vorwohnung abwenden, ein Eigentümer nicht** (`vorwohnung_eigentum`, `vorwohnung_miete_gekuendigt`):
  Nur bei Mietwohnungen verlangt § 23 Abs 2 lit c eine schriftliche Androhung und sechs Monate.
* **Die Überlassung an nicht Begünstigte führt erst nach Androhung und sechs Monaten zur Kündigung** (`nichtBeguenstigt_ohne_androhung`), seit
  2021; vorher gibt das Modell keine Antwort (`nichtBeguenstigt_alt`).
* **Die Insolvenz führt nicht zur Kündigung, sondern zur Fälligstellung, die das Land unterlassen darf** (`insolvenz_keine_pflicht`).

## Nicht modelliert

* § 23 Abs 3 (Teilbetrag je Wohnung oder Geschäftsraum) und Abs 4 (Verzinsung ab dem Kündigungsgrund mit dem höchstzulässigen Zinssatz nach § 6 Abs 5
  lit c Z 3): Berechnungsschlüssel und Zinssatz stehen in anderen Bestimmungen.
* § 24 Abs 2 (Einstellung spätestens mit der Tilgung des bezuschussten Kredits) ist als `spaetestensEinzustellen` abgebildet, die Rückforderung der
  Höhe nach nicht.
* Wer „nahestehende Person“ ist (§ 2) und ob eine Person begünstigt ist (§ 18): Tatsachen des Aufrufers. Die Wohnung in Abs 2 lit a ist als
  nicht benützt vorausgesetzt.
* Die Fassung des § 23 vor 2021 und die Regeln der früheren Förderungsgesetze (§ 45 Abs 1 bis 4).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 23, 24, 45 Abs 9 TWFG 1991 | `kuendigungsPflicht`, `faelligstellungMoeglich`, `vorwohnung_eigentum`

namespace AustrianLawLean.TirWFG.Kuendigung

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Regel Ende kalender2026)

/-- Nach welchem Recht die Förderung zugesichert wurde (§ 45 Abs 9). -/
inductive Recht where
  /-- Nach dem TWFG 1991. -/
  | twfg1991
  /-- Nach den früheren Wohnbauförderungsgesetzen (1954, 1968, 1984, Wohnhaussanierungsgesetz, Landeswohnbaufonds). -/
  | frueher
  deriving DecidableEq, Repr

/-- Beginn der geltenden Fassung des § 23 (`LTI40045115`). -/
def fassung23 : Datum := ⟨2021, 1, 1⟩

/-- Beginn der geltenden Fassung des § 24 (`LTI40033771`). -/
def fassung24 : Datum := ⟨2012, 7, 1⟩

/-- Die Gründe des § 23 Abs 1 und 2 mit den Tatsachen, die der Wortlaut zu jedem verlangt. -/
inductive Grund where
  /-- Abs 1 lit a: nach schriftlicher Mahnung und angemessener Frist nicht vollständig gezahlt. -/
  | zahlung (schriftlichGemahnt angemesseneFrist vollstaendigBezahlt : Bool)
  /-- Abs 1 lit b: Bedingungen oder Auflagen der Zusicherung nicht erfüllt. -/
  | auflagen
  /-- Abs 1 lit c: Kredit nicht bestimmungsgemäß verwendet. -/
  | widmungKredit
  /-- Abs 1 lit d: gesetzliche Verpflichtung zur Erhaltung des Gebäudes nicht erfüllt. -/
  | erhaltung
  /-- Abs 1 lit e: ohne Zustimmung des Landes umgewandelt, widmungswidrig verwendet, vereinigt, getrennt oder erheblich wertmindernd verändert. -/
  | umbau (zustimmungDesLandes : Bool)
  /-- Abs 1 lit f: Gebäude nicht ausreichend gegen Brandschaden versichert. -/
  | brandschutzversicherung
  /-- Abs 1 lit g: Recht am geförderten Objekt verloren. -/
  | rechtVerloren
  /-- Abs 2 lit a: die zur Eigennutzung bestimmte Wohnung wird nicht von Eigentümer oder Nahestehenden bewohnt. `krankheitOderKur`,
      `unterricht` und `beruf` sind die genannten Gründe vorübergehender Abwesenheit, `sonstWichtig` die offene Klausel. -/
  | leerstand (voruebergehend krankheitOderKur unterricht zwingenderBeruf : Bool) (sonstWichtig : Wertung)
  /-- Abs 2 lit b: Geschäftsräume werden nicht regelmäßig geschäftlich verwendet. -/
  | geschaeftsraeumeUngenutzt
  /-- Abs 2 lit c: Recht an der bisherigen Wohnung nicht aufgegeben (entgegen § 18 Abs 3). `androhung`: Tag der schriftlichen Androhung;
      `aufgegeben`: Tag, an dem der Mieter das Recht aufgab; `vermieterKuendigt`: Tag, an dem der Förderungswerber das Mietverhältnis kündigte. -/
  | vorwohnung (mietwohnung : Bool) (androhung aufgegeben vermieterKuendigt : Option Datum)
  /-- Abs 2 lit d: Anträge zur Einverleibung des Eigentums nicht binnen sechs Monaten gestellt. -/
  | eigentumsantrag (voraussetzungenAm : Datum) (antragAm : Option Datum)
  /-- Abs 2 lit e: der künftige Eigentümer unterfertigt die Urkunden ohne wichtigen Grund nicht. -/
  | urkundeNichtUnterfertigt (wichtigerGrund : Wertung)
  /-- Abs 2 lit f: Räume nicht binnen sechs Monaten nach Benützungsbewilligung oder Räumung in Benützung genommen. `erstreckt`: die Frist
      wurde aus wichtigen Gründen erstreckt bis zu diesem Tag. -/
  | nichtBezogen (bewilligungOderRaeumungAm : Datum) (bezogenAm erstreckt : Option Datum)
  /-- Abs 2 lit g: zu hoher Mietzins oder Umgehung der Mietzinsbestimmungen. -/
  | mietzins
  /-- Abs 2 lit h: Wohnung an nicht begünstigte Person überlassen. -/
  | nichtBeguenstigt (androhung mietverhaeltnisGekuendigt : Option Datum)

/-- Ergebnis für § 23 Abs 1 und 2 zu einem Tag. -/
inductive Folge where
  /-- Das Land hat den Kredit (mit mindestens sechs Monaten Frist) zu kündigen. -/
  | kuendigen
  /-- Von der Kündigung darf abgesehen werden (§ 23 Abs 6). -/
  | absehenMoeglich
  /-- Der Tatbestand ist (noch) nicht erfüllt. -/
  | keinGrund
  /-- Offen: eine Wertung oder die Fristverschiebung ist nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- Ende der sechsmonatigen Frist ab `t`, nach der Zivilrechtsregel (Lesart, siehe Kopf). -/
def sechsMonate (k : Fristkalender) (t : Datum) : Ende := Regel.zivilrecht.ende k (Datum.toTag (Datum.plusMonate t 6))

/-- Ist zum Tag `heute` die Sechsmonatsfrist ab `beginn` abgelaufen? `ja` erst nach dem spätesten möglichen letzten Tag. -/
def abgelaufen (k : Fristkalender) (beginn heute : Datum) : Wertung :=
  Wertung.nicht ((sechsMonate k beginn).rechtzeitig (Datum.toTag heute))

/-- Wurde die Handlung an `handlung` (falls sie stattfand) noch innerhalb der Frist ab `beginn` gesetzt? Keine Handlung ergibt `nein`. -/
def innerhalb (k : Fristkalender) (beginn : Datum) : Option Datum → Wertung
  | none => .nein
  | some h => (sechsMonate k beginn).rechtzeitig (Datum.toTag h)

/-- Kündigungspflicht nach einer Wertung: `ja` zwingt, `nein` gibt keinen Grund. -/
def ausWertung : Wertung → Folge
  | .ja => .kuendigen
  | .nein => .keinGrund
  | .offen => .offen

/-- § 23 Abs 2 lit c und h: Bleibt nach Androhung die Abhilfe in der Frist aus und ist die Frist abgelaufen, ist zu kündigen.
    `abhilfe`: früheste der Handlungen, die die Kündigung abwenden. -/
def nachAndrohung (k : Fristkalender) (androhung : Option Datum) (abhilfe : Wertung) (heute : Datum) : Folge :=
  match androhung with
  | none => .keinGrund
  | some a => ausWertung (Wertung.und (Wertung.nicht abhilfe) (abgelaufen k a heute))

/-- Die Tatbestände des § 23 Abs 1 und 2, ohne Fassungsprüfung und Abs 6. -/
def tatbestand (k : Fristkalender) (heute : Datum) : Grund → Folge
  | .zahlung gemahnt frist bezahlt => ausWertung (Wertung.ofBool (gemahnt && frist && !bezahlt))
  | .auflagen => .kuendigen
  | .widmungKredit => .kuendigen
  | .erhaltung => .kuendigen
  | .umbau zustimmung => ausWertung (Wertung.ofBool (!zustimmung))
  | .brandschutzversicherung => .kuendigen
  | .rechtVerloren => .kuendigen
  | .leerstand vor krank unter beruf sonst =>
      ausWertung (Wertung.nicht (Wertung.und (Wertung.ofBool vor) (Wertung.oder (Wertung.ofBool (krank || unter || beruf)) sonst)))
  | .geschaeftsraeumeUngenutzt => .kuendigen
  | .vorwohnung miete androhung aufgegeben gekuendigt =>
      if miete then
        match androhung with
        | none => .keinGrund
        | some a => nachAndrohung k androhung (Wertung.oder (innerhalb k a aufgegeben) (innerhalb k a gekuendigt)) heute
      else ausWertung (Wertung.ofBool aufgegeben.isNone)
  | .eigentumsantrag vAm antrag =>
      ausWertung (Wertung.und (Wertung.nicht (innerhalb k vAm antrag)) (abgelaufen k vAm heute))
  | .urkundeNichtUnterfertigt wichtig => ausWertung (Wertung.nicht wichtig)
  | .nichtBezogen ab bezogen erstreckt =>
      match erstreckt with
      | none => ausWertung (Wertung.und (Wertung.nicht (innerhalb k ab bezogen)) (abgelaufen k ab heute))
      | some bis =>
          ausWertung (Wertung.ofBool (decide (Datum.toTag bis < Datum.toTag heute) &&
            (bezogen.map (fun b => decide (Datum.toTag bis < Datum.toTag b))).getD true))
  | .mietzins => .kuendigen
  | .nichtBeguenstigt androhung gekuendigt =>
      match androhung with
      | none => .keinGrund
      | some a => nachAndrohung k androhung (innerhalb k a gekuendigt) heute

/-- § 23 Abs 6: Nur bei Abs 1 lit a darf abgesehen werden, wenn schutzwürdige Interessen gefährdet würden. -/
def mitAbs6 (g : Grund) (schutzGefaehrdet : Wertung) (f : Folge) : Folge :=
  match g, f with
  | .zahlung .., .kuendigen =>
      match schutzGefaehrdet with
      | .ja => .absehenMoeglich
      | .nein => .kuendigen
      | .offen => .offen
  | _, f => f

/-- § 23 Abs 1, 2, 6: die Folge eines Grundes, der zum Tag `heute` (mit den Tatsachen in `g`) zu beurteilen ist. `none`: vor dem 1. Jänner
    2021 oder bei einer Förderung nach früherem Recht (§ 45 Abs 9 nennt Abs 1 und 2 nicht).
    @key 20000205/p23/abs1
    @key 20000205/p23/abs2
    @key 20000205/p23/abs6 -/
def kuendigungsPflicht (k : Fristkalender) (recht : Recht) (heute : Datum) (schutzGefaehrdet : Wertung) (g : Grund) : Option Folge :=
  if recht = .frueher then none
  else if Datum.lt heute fassung23 then none
  else some (mitAbs6 g schutzGefaehrdet (tatbestand k heute g))

/-- Die Lagen des § 23 Abs 5. -/
inductive Sofortgrund where
  /-- lit a: Zwangsverwaltung oder Zwangsversteigerung bewilligt. -/
  | zwangsverwertung
  /-- lit b: Insolvenzverfahren eröffnet, mangels Vermögens nicht eröffnet oder Zahlungen eingestellt. -/
  | insolvenz
  /-- lit c: zu Unrecht gewährt wegen unrichtiger oder unvollständiger Angaben. -/
  | unrichtigeAngaben
  deriving DecidableEq, Repr

/-- § 23 Abs 5 und 6: Darf der Kredit sofort fällig gestellt werden? Eine Befugnis, keine Pflicht. Bei lit b kann das Land davon absehen, das
    ändert die Befugnis nicht. Seit 1. Jänner 2021 (Fassung `LTI40045115`; der Inhalt der Abs 5 und 6 ist gegenüber der Fassung davor gleich,
    das Modell beantwortet frühere Tage dennoch nicht).
    @key 20000205/p23/abs5 -/
def faelligstellungMoeglich (heute : Datum) (g : Option Sofortgrund) : Option Bool :=
  if Datum.lt heute fassung23 then none else some g.isSome

/-- Gründe des § 24 Abs 1 für die Einstellung und Rückforderung von Zuschüssen. -/
inductive Zuschussgrund where
  /-- lit a: Zuschuss oder bezuschusster Kredit nicht bestimmungsgemäß verwendet oder Kredit gekündigt. -/
  | zweckwidrigOderGekuendigt
  /-- lit b: Bedingungen oder Auflagen nicht erfüllt. -/
  | auflagen
  /-- lit c: Eigentum, Wohnungseigentum oder Baurecht ohne Zustimmung durch Rechtsgeschäft unter Lebenden übertragen. -/
  | uebertragung (zustimmung : Bool) (unterLebenden : Bool)
  /-- lit d: Erhaltungspflicht verletzt. -/
  | erhaltung
  /-- lit e: Wohnungen ohne Zustimmung umgewandelt oder widmungswidrig verwendet. -/
  | umwandlung (zustimmung : Bool)

/-- § 24 Abs 1: Sind die Zuschüsse einzustellen (und ab Eintritt des Grundes zurückzufordern)? `none` vor dem 1. Juli 2012.
    @key 20000205/p24/abs1 -/
def zuschussEinzustellen (heute : Datum) (g : Zuschussgrund) : Option Bool :=
  if Datum.lt heute fassung24 then none
  else some <| match g with
    | .zweckwidrigOderGekuendigt => true
    | .auflagen => true
    | .uebertragung zustimmung lebend => lebend && !zustimmung
    | .erhaltung => true
    | .umwandlung zustimmung => !zustimmung

/-- § 24 Abs 2: Die Zuschüsse sind spätestens mit der Tilgung des bezuschussten Kredits einzustellen.
    @key 20000205/p24/abs2 -/
def spaetestensEinzustellen (kreditGetilgt : Bool) : Bool := kreditGetilgt

/-! ## Beispiele und Sätze -/

/-- Ein Tag 2026 nach Ablauf der Frist aller Beispiele. -/
def heute2026 : Datum := ⟨2026, 11, 2⟩

/-- Der Kalender 2026/2027, Karfreitag offen. -/
def k26 : Fristkalender := kalender2026

theorem zahlung_nach_mahnung_kuendigen :
    kuendigungsPflicht k26 .twfg1991 heute2026 .nein (.zahlung true true false) = some .kuendigen ∧
    kuendigungsPflicht k26 .twfg1991 heute2026 .ja (.zahlung true true false) = some .absehenMoeglich ∧
    kuendigungsPflicht k26 .twfg1991 heute2026 .offen (.zahlung true true false) = some .offen ∧
    kuendigungsPflicht k26 .twfg1991 heute2026 .nein (.zahlung false true false) = some .keinGrund ∧
    kuendigungsPflicht k26 .twfg1991 heute2026 .nein (.zahlung true false false) = some .keinGrund ∧
    kuendigungsPflicht k26 .twfg1991 heute2026 .nein (.zahlung true true true) = some .keinGrund := by decide

/-- § 23 Abs 6 gilt nur für den Zahlungsrückstand, nicht für andere Gründe. -/
theorem abs6_nur_zahlung :
    kuendigungsPflicht k26 .twfg1991 heute2026 .ja .auflagen = some .kuendigen ∧
    kuendigungsPflicht k26 .twfg1991 heute2026 .ja .erhaltung = some .kuendigen := by decide

/-- Vor 2021 und bei früherer Förderung antwortet das Modell nicht; am 1. Jänner 2021 beginnt die Fassung. -/
theorem fassungsgrenze :
    kuendigungsPflicht k26 .twfg1991 ⟨2020, 12, 31⟩ .nein .auflagen = none ∧
    kuendigungsPflicht k26 .twfg1991 ⟨2021, 1, 1⟩ .nein .auflagen = some .kuendigen ∧
    kuendigungsPflicht k26 .frueher heute2026 .nein .auflagen = none := by decide

theorem nichtBeguenstigt_alt :
    kuendigungsPflicht k26 .twfg1991 ⟨2020, 6, 1⟩ .nein (.nichtBeguenstigt none none) = none := by decide

theorem nichtBeguenstigt_ohne_androhung :
    kuendigungsPflicht k26 .twfg1991 heute2026 .nein (.nichtBeguenstigt none none) = some .keinGrund := by decide

/-- Androhung am 2. März 2026 (Montag): Frist bis 2. September 2026. Kündigt der Förderungswerber am letzten Tag, gibt es keinen Grund;
    ohne Kündigung am 2. September noch nicht, am 3. September schon. -/
theorem androhung_sechs_monate :
    kuendigungsPflicht k26 .twfg1991 heute2026 .nein (.nichtBeguenstigt (some ⟨2026, 3, 2⟩) (some ⟨2026, 9, 2⟩)) = some .keinGrund ∧
    kuendigungsPflicht k26 .twfg1991 ⟨2026, 9, 2⟩ .nein (.nichtBeguenstigt (some ⟨2026, 3, 2⟩) none) = some .keinGrund ∧
    kuendigungsPflicht k26 .twfg1991 ⟨2026, 9, 3⟩ .nein (.nichtBeguenstigt (some ⟨2026, 3, 2⟩) none) = some .kuendigen ∧
    kuendigungsPflicht k26 .twfg1991 heute2026 .nein (.nichtBeguenstigt (some ⟨2026, 3, 2⟩) (some ⟨2026, 9, 3⟩)) = some .kuendigen := by
  decide

/-- Fällt der letzte Tag auf einen Samstag (5. September 2026, Androhung 5. März), läuft die Frist bis Montag, 7. September. -/
theorem androhung_wochenende :
    kuendigungsPflicht k26 .twfg1991 ⟨2026, 9, 7⟩ .nein (.nichtBeguenstigt (some ⟨2026, 3, 5⟩) none) = some .keinGrund ∧
    kuendigungsPflicht k26 .twfg1991 ⟨2026, 9, 8⟩ .nein (.nichtBeguenstigt (some ⟨2026, 3, 5⟩) none) = some .kuendigen := by decide

/-- Bei Mietwohnungen verlangt lit c Androhung und sechs Monate; die Aufgabe durch den Mieter oder die Kündigung durch den Förderungswerber in der
    Frist wendet die Kündigung ab. -/
theorem vorwohnung_miete_gekuendigt :
    kuendigungsPflicht k26 .twfg1991 heute2026 .nein (.vorwohnung true none none none) = some .keinGrund ∧
    kuendigungsPflicht k26 .twfg1991 heute2026 .nein (.vorwohnung true (some ⟨2026, 3, 2⟩) none none) = some .kuendigen ∧
    kuendigungsPflicht k26 .twfg1991 heute2026 .nein (.vorwohnung true (some ⟨2026, 3, 2⟩) (some ⟨2026, 9, 2⟩) none) = some .keinGrund ∧
    kuendigungsPflicht k26 .twfg1991 heute2026 .nein (.vorwohnung true (some ⟨2026, 3, 2⟩) none (some ⟨2026, 9, 2⟩)) = some .keinGrund := by decide

/-- Bei Eigentum genügt das Nichtaufgeben, ohne Androhung; die Aufgabe (egal wann) beseitigt den Grund. -/
theorem vorwohnung_eigentum (heute : Datum) (a g : Option Datum) (h : Datum.lt heute fassung23 = false) (w : Wertung) :
    kuendigungsPflicht k26 .twfg1991 heute w (.vorwohnung false a none g) = some .kuendigen ∧
    kuendigungsPflicht k26 .twfg1991 heute w (.vorwohnung false a (some ⟨2026, 1, 1⟩) g) = some .keinGrund := by
  simp [kuendigungsPflicht, h, tatbestand, ausWertung, mitAbs6, Wertung.ofBool]

example : kuendigungsPflicht k26 .twfg1991 heute2026 .offen (.vorwohnung false none none none) = some .kuendigen :=
  (vorwohnung_eigentum heute2026 none none (by decide) .offen).1

/-- Leerstand: vorübergehende Abwesenheit aus genannten Gründen schadet nicht, ein sonstiger Grund ist eine Wertung, ohne „vorübergehend“
    hilft kein Grund. -/
theorem leerstand_ausnahmen :
    kuendigungsPflicht k26 .twfg1991 heute2026 .nein (.leerstand true true false false .nein) = some .keinGrund ∧
    kuendigungsPflicht k26 .twfg1991 heute2026 .nein (.leerstand true false false true .nein) = some .keinGrund ∧
    kuendigungsPflicht k26 .twfg1991 heute2026 .nein (.leerstand true false false false .offen) = some .offen ∧
    kuendigungsPflicht k26 .twfg1991 heute2026 .nein (.leerstand true false false false .nein) = some .kuendigen ∧
    kuendigungsPflicht k26 .twfg1991 heute2026 .nein (.leerstand false true true true .ja) = some .kuendigen := by decide

/-- Anträge auf Eigentumseinverleibung: binnen sechs Monaten nach Vorliegen der Voraussetzungen. Vor Fristablauf besteht noch kein Grund. -/
theorem eigentumsantrag_frist :
    kuendigungsPflicht k26 .twfg1991 ⟨2026, 9, 2⟩ .nein (.eigentumsantrag ⟨2026, 3, 2⟩ none) = some .keinGrund ∧
    kuendigungsPflicht k26 .twfg1991 ⟨2026, 9, 3⟩ .nein (.eigentumsantrag ⟨2026, 3, 2⟩ none) = some .kuendigen ∧
    kuendigungsPflicht k26 .twfg1991 heute2026 .nein (.eigentumsantrag ⟨2026, 3, 2⟩ (some ⟨2026, 9, 2⟩)) = some .keinGrund ∧
    kuendigungsPflicht k26 .twfg1991 heute2026 .nein (.eigentumsantrag ⟨2026, 3, 2⟩ (some ⟨2026, 9, 3⟩)) = some .kuendigen := by decide

/-- Nichtbezug: eine Erstreckung verschiebt das Ende. -/
theorem bezug_erstreckung :
    kuendigungsPflicht k26 .twfg1991 ⟨2026, 9, 3⟩ .nein (.nichtBezogen ⟨2026, 3, 2⟩ none none) = some .kuendigen ∧
    kuendigungsPflicht k26 .twfg1991 ⟨2026, 9, 3⟩ .nein (.nichtBezogen ⟨2026, 3, 2⟩ none (some ⟨2026, 12, 31⟩)) = some .keinGrund ∧
    kuendigungsPflicht k26 .twfg1991 ⟨2027, 1, 4⟩ .nein (.nichtBezogen ⟨2026, 3, 2⟩ none (some ⟨2026, 12, 31⟩)) = some .kuendigen := by decide

/-- Insolvenz ist kein Kündigungsgrund des Abs 1 oder 2, sondern eine Fälligstellungsbefugnis. -/
theorem insolvenz_keine_pflicht :
    faelligstellungMoeglich heute2026 (some .insolvenz) = some true ∧
    faelligstellungMoeglich heute2026 none = some false ∧
    faelligstellungMoeglich ⟨2020, 1, 1⟩ (some .insolvenz) = none := by decide

theorem zuschuss_uebertragung :
    zuschussEinzustellen heute2026 (.uebertragung false true) = some true ∧
    zuschussEinzustellen heute2026 (.uebertragung true true) = some false ∧
    zuschussEinzustellen heute2026 (.uebertragung false false) = some false ∧
    zuschussEinzustellen ⟨2012, 6, 30⟩ .auflagen = none ∧
    zuschussEinzustellen ⟨2012, 7, 1⟩ .auflagen = some true ∧
    spaetestensEinzustellen true = true ∧ spaetestensEinzustellen false = false := by decide

end AustrianLawLean.TirWFG.Kuendigung
