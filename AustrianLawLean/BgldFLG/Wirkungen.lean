import AustrianLawLean.Flurverfassung.Belastungen
import AustrianLawLean.Grundlagen.Fristende

/-!
# Burgenländisches Flurverfassungs-Landesgesetz: Wirkungen des Verfahrens, Agrargemeinschaften, Teilung, Fristen und Strafen

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Flurverfassungs-Landesgesetz (Gesetz vom 27. Juli 1970, Gesetzesnummer 10000082), Gesamtfassung abgerufen am 26. Dezember
2026, CC BY 4.0. Fassung: § 4 `LBG40009628`, § 5 `LBG40009629`, § 6 `LBG40003783`, § 27 `LBG12001426`, § 28 `LBG12001428`,
§ 55 `LBG40003793`, § 56 `LBG40009664`, § 57 `LBG40022312`, § 62 `LBG12001456`, § 98 `LBG40015846`, § 105 `LBG40003796`,
§ 106 `LBG40003797`.

Wortlaut (Auszug):

* § 55 Abs 1: „sofern es sich nicht um eine Veräußerung von Grundflächen bis zu einem Ausmaß von 1.000 m 2 oder um einen Tausch von
  Grundstücken handelt“.
* § 57 Abs 1: „Erklärt die Agrargemeinschaft nicht innerhalb von 6 Wochen vom Tage der Anzeige der beabsichtigten Übertragung an gerechnet,
  das Anteilsrecht selbst erwerben zu wollen, kann die Übertragung durchgeführt werden.“
* § 62 Abs 1: „wird auf Antrag von mindestens zwei Drittel der Anteile der Mitglieder der Agrargemeinschaft durch Bescheid eingeleitet.“
* § 98 Abs 3: „so steht den Vertragspartnern das Recht zu, binnen 30 Tagen nach Zustellung des Bescheides vom Vertrag zurückzutreten.“
* § 106 Abs 1: „wird unbeschadet einer allfälligen strafgerichtlichen Ahndung mit einer Geldstrafe bis zu 2.200 Euro oder Arrest bis zu sechs
  Wochen bestraft.“

## Geltungsbeginn

RIS „ab“: § 27 und § 28 und § 62 seit 22. Oktober 1970 (Stammfassung); §§ 4 und 5 seit 8. September 1979; §§ 6, 55, 56, 105, 106 seit
27. September 2003; § 57 seit 1. Jänner 2021; § 98 seit 1. Jänner 2014. Jede Funktion mit Stichtag oder Datum gibt davor `none`. Die
Bausteine ohne Datum (`versagen`, `erteilenDarf`) rechnen nur die gelesene Fassung. Frühere
Fassungen der §§ 6, 55 bis 57, 98, 105 und 106 sind nicht verglichen (§ 57 Abs 1 hatte nach § 109 Abs 4 und 5 im Jahr 2020 befristete
Fassungen).

## Lesarten

* **Flurbereinigungsübereinkommen (§ 45 Abs 3):** Sie ‚bedürfen keiner auf Landesgesetzen beruhenden Genehmigungen‘. Ob das auch die §§ 55 und
  56 erfasst, ist offen; die Funktionen dazu setzen ein Geschäft außerhalb eines solchen Übereinkommens voraus.
* **Stichtag (Lesart):** der Tag des Vorhabens, des Geschäfts, der Anzeige, der Zustellung oder der Tat.
* **Verfügungsvorbehalt (§ 6 Abs 1):** Die Beschränkungen gelten nur, soweit die Verordnung nach § 3 sie verfügt („können … verfügt
  werden“), und nicht für Grundstücke, die Bergbauzwecken dienen oder bestehende Gewinnungsberechtigungen berühren. Bauwerke,
  Einfriedungen, Wege und dergleichen nennt § 6 Abs 2 gesondert (Anhörung der Agrarbehörde im Verfahren der zuständigen Gemeindebehörde);
  das Modell führt für sie keine Bewilligung der Agrarbehörde.
* **Flächenschwelle (§ 55 Abs 1):** „bis zu 1.000 m²“ schließt 1000 m² ein. Die Ausnahme gilt für Veräußerung (bis zu dieser Fläche) und
  Tausch (ohne Fläche), nicht für die Belastung.
* **Voraussetzungen (§ 55 Abs 2):** „darf nur erteilt werden, wenn a) … und b) …“: beide sind notwendig; sind beide erfüllt, sagt der Satz
  nicht, dass die Genehmigung zu erteilen ist, daher `offen`.
* **Frist des § 57 Abs 1:** 6 Wochen sind 42 Tage ab der Anzeige. Die Erklärung geht an den Verkäufer (Vorkaufsrecht), das Modell rechnet
  das Ende nach dem Zivilrecht (`Fristende.Regel.zivilrecht`). Eine Verlängerung durch die Agrarbehörde ist eine Eingabe.
* **Zweidrittel (§ 62):** Abs 1 nennt Anteile. Abs 2 sagt nur „mit Zweidrittelmehrheit“, ohne Bezug; das Modell rechnet nach Köpfen und nach
  Anteilen und gibt `offen`, wo beide verschieden ausgehen. Für die Lesart nach Anteilen spricht, dass das Gesetz an anderer Stelle
  (Beschlüsse der Vollversammlung) ausdrücklich nach Anteilen rechnet; entschieden ist das damit nicht.
* **Gerichtliche Ahndung (§ 106 Abs 1):** „unbeschadet einer allfälligen strafgerichtlichen Ahndung“: die Verwaltungsstrafe bleibt neben der
  gerichtlichen (anders als § 117 K-FLG). Das gilt nur für Abs 1.

## Rechtsprechung

Abgefragt am 26. Dezember 2026 (`ris.py judikatur "FlVfLG Bgld 1970 §…" --gericht Vwgh`, Rechtssätze): § 4 (11 Treffer), § 6 (0),
§ 27 (2), § 28 (2), § 45 (2), § 55 (0), § 56 (9), § 57 (7), § 62 (0), § 98 (1), § 105 (0), § 106 (0). `Justiz` mit `"Bgld FLG"`: 8 Treffer
(ohne Zuordnung zu diesen Stellen gesichtet). § 5 nicht abgefragt. Für das Modell:

* VwGH 2009/07/0040 (16. 12. 2010, ECLI:AT:VWGH:2010:2009070040.X01) zu § 57 Abs 1: Die Ausübung des Vorkaufsrechts »erfordert nicht nur die fristgerechte Erklärung des Berechtigten, das Vorkaufsrecht auszuüben, sondern zumindest auch ein fristgerechtes, konkretes und reales Zahlungsangebot«
  (`vorkaufAusgeuebt`). Er erging zur damaligen Fassung des § 57.
* VwGH 2002/07/0005 (25. 4. 2002, ECLI:AT:VWGH:2002:2002070005.X01): Anzeige und Erklärung beziehen sich auf einen konkreten
  Übertragungsvorgang mit feststehenden Vertragspartnern; das Modell setzt ein solches Geschäft voraus.
* VwGH 2002/07/0116 zu § 28: Herrschendes und dienendes Grundstück müssen nicht beide einbezogen sein.

## Spannungen

### Beim Vorkauf der Agrargemeinschaft genügt die bloße Erklärung nicht
**Art:** Ergänzung

**Wortlaut:** § 57 Abs 1 Bgld. FLG: „Erklärt die Agrargemeinschaft nicht innerhalb von 6 Wochen vom Tage der Anzeige der beabsichtigten Übertragung an gerechnet,
das Anteilsrecht selbst erwerben zu wollen, kann die Übertragung durchgeführt werden.“ (`LBG40022312`)

**Rechtsprechung:** VwGH 2009/07/0040, 16. 12. 2010, ECLI:AT:VWGH:2010:2009070040.X01 (zur damaligen Fassung): »erfordert nicht nur die fristgerechte Erklärung des Berechtigten, das Vorkaufsrecht auszuüben, sondern zumindest auch ein fristgerechtes, konkretes und reales Zahlungsangebot«

**Modell:** folgt dem Gericht (`vorkaufAusgeuebt`); `erklaerung_ohne_angebot_genuegt_nicht` zeigt den Unterschied an einem Beispiel.

## Befunde

* **Niedrigere Schwelle als in Kärnten und Oberösterreich (`bgld_schwelle_grenze`):** Im Burgenland braucht schon eine Veräußerung von 1001 m²
  die Genehmigung; bis einschließlich 1000 m² nicht.
* **Erklärung allein reicht beim Vorkauf nicht (`erklaerung_ohne_angebot_genuegt_nicht`):** Die Agrargemeinschaft muss auch rechtzeitig ein
  Zahlungsangebot machen. Ob Erklärung und Angebot zusammen genügen, sagt der Rechtssatz nicht.
* **Keine Subsidiarität (ausgewiesen, `bgld_gericht_bleibt_uebertretung`):** Eine gerichtlich strafbare Tat nach § 106 Abs 1 bleibt Verwaltungsübertretung; nach Abs 2 nicht.
* **Sitzungsstörung (`stoerung_niedriger_rahmen`):** Für Störungen und verletzte Mitgliederpflichten gilt der Rahmen von 73 Euro
  oder zwei Wochen.

## Nicht modelliert

* Vertretung der Agrargemeinschaft bei der Erklärung nach § 57 (Obmann mit Stellvertreter, VwGH 2002/07/0005).
* § 6 Abs 1 (Nichtigkeit anderer Bewilligungen), Abs 2 bis 8 außer dem Vorbehalt (Anhörung, Betreten, Duldung).
* § 27 Abs 1 bis 3 (Eigentumsübergang, Surrogation, Teilabfindungen), § 28 Abs 3 bis 5.
* § 55 bei Rechtsgeschäften, die kein Verkauf, Tausch oder Belasten sind; § 56 Abs 1 und 3 (Form der Übertragung, Bindung walzender Anteile).
* § 62 Abs 3 (Vorbehalt), die wirtschaftlichen Voraussetzungen (§ 61).
* § 105 Abs 1, 3 und 4 (Mahnung, Verzugszinsen, Vollstreckung); § 106 Abs 3 (privatrechtliche Ansprüche), Verjährung (§ 31 VStG,
  `VStG.Verjaehrung`) und Versuch.
-/

-- Modultabelle: §§ 4 bis 6, 27 Abs 4, 28, 55 bis 57, 62, 98 Abs 3, 105 Abs 2, 106 Bgld. FLG (Vorbehalte, Verkauf, Anteile, Teilung, Fristen, Strafen) | `bgld_schwelle_grenze`, `bgld_zweidrittel_grenze`, `vorkauf_frist_grenze`, `erklaerung_ohne_angebot_genuegt_nicht`, `stoerung_niedriger_rahmen`

namespace AustrianLawLean.BgldFLG.Wirkungen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Regel argKalender fristendeAvg33)
open AustrianLawLean.Flurverfassung.Belastungen (gilt)

/-! ## §§ 4 und 5: Einbeziehung, Ausscheidung, Einstellung -/

/-- § 4 Abs 1 Bgld. FLG: Einbeziehung mit Bescheid. `zurFlureinteilung`: die Einbeziehung dient der zweckmäßigen Flureinteilung; sie ist dann nur
bis zur Erlassung des Bewertungsplanes zulässig (`nachBewertungsplan`). `true` heißt: zeitlich zulässig. `none` vor dem 8. September 1979. -/
def einbeziehungZeitlich (stichtag : Datum) (zurFlureinteilung nachBewertungsplan : Bool) : Option Bool :=
  if !gilt ⟨1979, 9, 8⟩ stichtag then none else some (!(zurFlureinteilung && nachBewertungsplan))

/-- § 4 Abs 2 Bgld. FLG: Ausscheiden mit Bescheid ist möglich, wenn es zur Erreichung der Verfahrensziele zweckmäßig ist („können“). -/
def ausscheidung (stichtag : Datum) (zweckmaessig : Wertung) : Option Wertung :=
  if gilt ⟨1979, 9, 8⟩ stichtag then some zweckmaessig else none

/-- § 5 Abs 1 Bgld. FLG: Die Agrarbehörde **kann** das Verfahren mit Verordnung aussetzen oder einstellen, wenn Umstände die gesetzmäßige
Zusammenlegung beeinträchtigen. `ja` heißt: Sie darf (anders als § 5 K-FLG und § 5 Oö. FLG, die ein Muss anordnen). -/
def einstellungZulaessig (stichtag : Datum) (beeintraechtigt : Wertung) : Option Wertung :=
  if gilt ⟨1979, 9, 8⟩ stichtag then some beeintraechtigt else none

/-- § 5 Abs 2 Bgld. FLG: Sind durch das Verfahren bleibende Vorteile entstanden, haben die Parteien Beiträge zu leisten. `ja` heißt: Pflicht. -/
def beitragNachEinstellung (stichtag : Datum) (bleibendeVorteile : Wertung) : Option Wertung :=
  if gilt ⟨1979, 9, 8⟩ stichtag then some bleibendeVorteile else none

/-! ## § 6: Eigentumsbeschränkungen -/

/-- Die Vorhaben, die § 6 Abs 1 lit a und b nennt, und ein Rest. -/
inductive Vorhaben where
  /-- lit a: Änderung der Benützungsart. -/
  | benuetzungsart
  /-- lit b: Landschaftselemente (Bäume, Sträucher, Hohlwege, Feuchtflächen, Brunnen, Gräben). -/
  | landschaftselement
  /-- Anderes, etwa ein Bauwerk (Abs 2) oder ein Pachtvertrag. -/
  | sonstiges
  deriving Repr, DecidableEq

/-- § 6 Abs 1 Bgld. FLG: Braucht das Vorhaben die Bewilligung der Agrarbehörde? `a`, `b`: die Verordnung verfügt lit a bzw. lit b;
`bergbau`: Das Grundstück dient Bergbauzwecken oder berührt bestehende Gewinnungsberechtigungen. `none` vor dem 27. September 2003. -/
def bewilligungNoetig (stichtag : Datum) (a b bergbau : Bool) (v : Vorhaben) : Option Bool :=
  if !gilt ⟨2003, 9, 27⟩ stichtag then none
  else some (!bergbau && (match v with
    | .benuetzungsart => a
    | .landschaftselement => b
    | .sonstiges => false))

/-- § 6 Abs 1 letzter Satz Bgld. FLG: Die Bewilligung ist zu versagen, wenn das Vorhaben den Zusammenlegungserfolg beeinträchtigen könnte;
`ja` heißt versagen. -/
def versagen (beeintraechtigung : Wertung) : Wertung := beeintraechtigung

/-! ## § 27 Abs 4, § 28: Rechte Dritter -/

/-- § 27 Abs 4 Bgld. FLG: Auszahlung der Geldabfindung (gemeinsamer Baustein). `none` vor dem 22. Oktober 1970. -/
def geldabfindungAuszahlung (stichtag : Datum) (unbestritten zustimmung : Bool) : Option Flurverfassung.Belastungen.Auszahlung :=
  if gilt ⟨1970, 10, 22⟩ stichtag then some (Flurverfassung.Belastungen.auszahlung unbestritten zustimmung) else none

/-- § 28 Abs 1 und 2 Bgld. FLG: Schicksal einer Last (gemeinsamer Baustein). `none` vor dem 22. Oktober 1970. -/
def lastSchicksal (stichtag : Datum) (art : Flurverfassung.Belastungen.Lastart) (titel480 : Bool) (notwendig : Wertung) :
    Option Flurverfassung.Belastungen.Schicksal :=
  if gilt ⟨1970, 10, 22⟩ stichtag then some (Flurverfassung.Belastungen.schicksal art titel480 notwendig) else none

/-! ## § 55: Veräußerung und Belastung agrargemeinschaftlicher Grundstücke -/

/-- Das Geschäft. -/
inductive Geschaeft where
  | veraeusserung
  | tausch
  | belastung
  deriving Repr, DecidableEq

/-- § 55 Abs 1 Bgld. FLG: Braucht das Geschäft die Genehmigung? `flaecheM2` in Quadratmetern. `none` vor dem 27. September 2003. -/
def genehmigungNoetig (stichtag : Datum) (g : Geschaeft) (flaecheM2 : Nat) : Option Bool :=
  if !gilt ⟨2003, 9, 27⟩ stichtag then none
  else some (match g with
    | .veraeusserung => decide (1000 < flaecheM2)
    | .tausch => false
    | .belastung => true)

/-- § 55 Abs 2 Bgld. FLG: Die Genehmigung darf nur erteilt werden, wenn der Wirtschaftsbetrieb der Agrargemeinschaft oder der
Stammsitzliegenschaften nicht gefährdet wird (`ungefaehrdet`) und
Interessen der Landeskultur nicht verletzt werden (`landeskulturGewahrt`). `nein`: darf nicht erteilt werden; sind beide erfüllt, sagt
der Satz nicht, dass sie zu erteilen ist, daher `offen`. -/
def erteilenDarf (ungefaehrdet landeskulturGewahrt : Wertung) : Wertung :=
  match ungefaehrdet.und landeskulturGewahrt with
  | .nein => .nein
  | _ => .offen

/-! ## §§ 56 und 57: Anteilsrechte -/

/-- Wer das Anteilsrecht erwirbt (§ 56 Abs 2 lit a bis d). -/
inductive Erwerber where
  /-- lit a: ein Mitglied der Agrargemeinschaft. -/
  | mitglied
  /-- lit b: Eigentümer land- und forstwirtschaftlicher Grundstücke in der Sitzgemeinde oder in einer Gemeinde mit Grundstücken der
  Agrargemeinschaft, der auch seinen Hauptwohnsitz in einer dieser Gemeinden hat. -/
  | ortsansaessigerLandwirt
  /-- lit c: die Agrargemeinschaft selbst. -/
  | agrargemeinschaft
  /-- lit d: eine andere Person. -/
  | andere
  deriving Repr, DecidableEq

/-- § 56 Abs 2 Bgld. FLG: Ist die Übertragung zu genehmigen? `vorkaufAusgeuebt`: die Agrargemeinschaft hat das Vorkaufsrecht nach § 57
ausgeübt; `zustimmungAg`: sie stimmt zu; `gesetzlicherErbe`: die Person wäre zur gesetzlichen Erbfolge nach dem Verfügenden berufen.
`none`: vor dem 27. September 2003 oder ein Fall, für den der Satz keine Pflicht zur Genehmigung ausspricht. -/
def zuGenehmigen (stichtag : Datum) (e : Erwerber) (vorkaufAusgeuebt zustimmungAg gesetzlicherErbe : Bool) : Option Bool :=
  if !gilt ⟨2003, 9, 27⟩ stichtag then none
  else
    let erfuellt := match e with
      | .mitglied => !vorkaufAusgeuebt
      | .ortsansaessigerLandwirt => !vorkaufAusgeuebt
      | .agrargemeinschaft => true
      | .andere => zustimmungAg || gesetzlicherErbe
    if erfuellt then some true else none

/-- § 57 Abs 1 Bgld. FLG: Ist die beabsichtigte Übertragung der Agrargemeinschaft anzuzeigen? Nur bei Erwerb nach § 56 Abs 2 lit a und b, und
nicht an gesetzliche Erben. `none` vor dem 1. Jänner 2021. -/
def anzeigepflicht (stichtag : Datum) (e : Erwerber) (gesetzlicherErbe : Bool) : Option Bool :=
  if !gilt ⟨2021, 1, 1⟩ stichtag then none
  else some ((e == .mitglied || e == .ortsansaessigerLandwirt) && !gesetzlicherErbe)

/-- § 57 Abs 1 Bgld. FLG: Ist die Erklärung der Agrargemeinschaft, das Anteilsrecht selbst erwerben zu wollen, rechtzeitig (binnen 6 Wochen ab
der Anzeige, gegebenenfalls bis `verlaengertBis`; eine Verlängerung verkürzt die Frist nie)? `none` vor dem 1. Jänner 2021; eine Erklärung vor der Anzeige ist `offen`. -/
def vorkaufRechtzeitig (anzeige erklaerung : Datum) (verlaengertBis : Option Datum) : Option Wertung :=
  if !gilt ⟨2021, 1, 1⟩ anzeige then none
  else
    let regel := Datum.plusTage anzeige 42
    let ende := match verlaengertBis with
      | some d => if Datum.lt d regel then regel else d
      | none => regel
    some (if Datum.lt erklaerung anzeige then .offen
      else (Regel.zivilrecht.ende (argKalender .offen) ende.toTag).rechtzeitig erklaerung.toTag)

/-- § 57 Abs 1 Bgld. FLG iVm § 1075 ABGB nach VwGH 2009/07/0040: Ist das Vorkaufsrecht wirksam ausgeübt? Neben der Erklärung braucht es
zumindest ein fristgerechtes, konkretes und reales Zahlungsangebot (`angebot`, der Tag des Angebots; `none`: keines gemacht). Beide
werden an derselben Frist gemessen. Der Rechtssatz nennt nur Mindesterfordernisse: Fehlt eines, ist das Ergebnis `nein`; sind beide
rechtzeitig, ist nicht gesagt, dass das genügt, daher `offen`. `none` vor dem 1. Jänner 2021. -/
def vorkaufAusgeuebt (anzeige erklaerung : Datum) (angebot verlaengertBis : Option Datum) : Option Wertung :=
  match vorkaufRechtzeitig anzeige erklaerung verlaengertBis with
  | none => none
  | some e => some (match angebot with
    | none => .nein
    | some a => match e.und ((vorkaufRechtzeitig anzeige a verlaengertBis).getD .offen) with
      | .ja => .offen
      | w => w)

/-- § 57 Abs 2 Bgld. FLG: Mit der Begründung des Erwerbs durch die Agrargemeinschaft darf nur versagt werden, wenn ihr Übernahmepreis
mindestens so hoch ist wie das Gebot des Dritten. Beträge in Cent. Die Bedingung ist nur notwendig: `nein` heißt, diese Begründung
trägt die Versagung nicht; ist sie erfüllt, bleibt es `offen`, ob versagt werden darf. -/
def versagungWegenErwerbPreis (stichtag : Datum) (preisAgCent gebotDritterCent : Nat) : Option Wertung :=
  if gilt ⟨2021, 1, 1⟩ stichtag then some (if gebotDritterCent ≤ preisAgCent then .offen else .nein) else none

/-! ## § 62: Teilung auf Antrag -/

/-- § 62 Abs 1 Bgld. FLG: Teilungsverfahren nach § 60 lit a und c werden auf Antrag von mindestens zwei Dritteln der Anteile der Mitglieder
eingeleitet. `none` vor dem 22. Oktober 1970 oder bei unmöglichen Zahlen. -/
def teilungsantragGenuegt (stichtag : Datum) (anteile anteileDafuer : Nat) : Option Bool :=
  if !gilt ⟨1970, 10, 22⟩ stichtag || decide (anteile < anteileDafuer ∨ anteile = 0) then none
  else some (decide (2 * anteile ≤ 3 * anteileDafuer))

/-- Zustimmung der übrigen Mitglieder zur Sonderteilung nach Köpfen und nach Anteilen. -/
structure Uebrige where
  /-- Alle übrigen Mitglieder. -/
  koepfe : Nat
  /-- Davon die Zustimmenden. -/
  dafuer : Nat
  /-- Anteile der übrigen Mitglieder. -/
  anteile : Nat
  /-- Anteile der Zustimmenden. -/
  anteileDafuer : Nat

/-- § 62 Abs 2 Bgld. FLG: Die Sonderteilung darf nur eingeleitet werden, wenn die übrigen Mitglieder mit Zweidrittelmehrheit zustimmen. Der
Bezug (Köpfe oder Anteile) ist nicht gesagt; stimmen beide Rechnungen überein, steht das Ergebnis fest. `none` vor dem 22. Oktober 1970 oder bei
unmöglichen Zahlen. -/
def sonderteilungZustimmung (stichtag : Datum) (u : Uebrige) : Option Wertung :=
  if !gilt ⟨1970, 10, 22⟩ stichtag || decide (u.koepfe < u.dafuer ∨ u.anteile < u.anteileDafuer ∨ u.koepfe = 0 ∨ u.anteile = 0) then none
  else
    let k := decide (2 * u.koepfe ≤ 3 * u.dafuer)
    let a := decide (2 * u.anteile ≤ 3 * u.anteileDafuer)
    some (if k && a then .ja else if !k && !a then .nein else .offen)

/-! ## § 98 Abs 3 und § 105 Abs 2: Fristen -/

/-- § 98 Abs 3 Bgld. FLG: Rücktritt binnen 30 Tagen nach Zustellung des Unvereinbarkeitsbescheids. `none` vor dem 1. Jänner 2014. -/
def ruecktrittRechtzeitig (zustellung erklaerung : Datum) : Option Wertung :=
  if !gilt ⟨2014, 1, 1⟩ zustellung then none
  else some (if Datum.lt erklaerung zustellung then .offen
    else (Regel.zivilrecht.ende (argKalender .offen) (Datum.plusTage zustellung 30).toTag).rechtzeitig erklaerung.toTag)

/-- § 105 Abs 2 Bgld. FLG: Antrag auf Entscheidung über Kostenbeiträge binnen zwei Wochen nach Zustellung der Zahlungsaufforderung, Ende nach
§ 33 Abs 2 AVG verschoben. `none` vor dem 27. September 2003. Für Zustellungen vom 7. März bis 30. April 2020 ebenfalls `none`: Die Frist
berührt die Unterbrechung nach dem COVID-19-Verwaltungsrechtlichen Begleitgesetz, das hier nicht gerechnet wird. Ein Antrag vor der Zustellung ist nicht geregelt (`none`). -/
def kostenantragRechtzeitig (zustellung antrag : Datum) : Option Bool :=
  if !gilt ⟨2003, 9, 27⟩ zustellung || (Datum.le ⟨2020, 3, 7⟩ zustellung && Datum.le zustellung ⟨2020, 4, 30⟩) then none
  else if Datum.lt antrag zustellung then none
  else some (Datum.le antrag (fristendeAvg33 (Datum.plusTage zustellung 14)))

/-! ## § 106: Übertretungen -/

/-- § 106 Abs 1 lit a bis c und Abs 2 Bgld. FLG. -/
inductive Tatbestand where
  /-- Abs 1 lit a: Einrichtungen, Zeichen, Markierungen beschädigen, beseitigen, versetzen, unkenntlich machen oder zerstören. -/
  | zeichen
  /-- Abs 1 lit b: Anordnungen der Agrarbehörde (Verordnungen und Bescheide) zuwiderhandeln. -/
  | anordnung
  /-- Abs 1 lit c: Organe an Befugnissen hindern oder behindern. -/
  | organbehinderung
  /-- Abs 2: Sitzungen oder Versammlungen durch ungebührliches Verhalten stören. -/
  | stoerung
  /-- Abs 2: trotz Aufforderung Pflichten als Mitglied oder Organ nicht erfüllen. -/
  | pflichtverletzung
  deriving Repr, DecidableEq

/-- Geldstrafe in Cent und Arrest in Tagen (jeweils bis zu). -/
structure Rahmen where
  /-- Höchste Geldstrafe in Cent. -/
  geldCent : Nat
  /-- Höchster Arrest in Tagen. -/
  tage : Nat
  deriving Repr, DecidableEq

/-- Ergebnis zur Strafbarkeit. -/
inductive Strafe where
  /-- Verwaltungsübertretung im Rahmen. -/
  | uebertretung (r : Rahmen)
  /-- Keine Verwaltungsübertretung: Die Tat ist gerichtlich strafbar. -/
  | gerichtlich
  deriving Repr, DecidableEq

/-- § 106 Bgld. FLG. „unbeschadet einer allfälligen strafgerichtlichen Ahndung“ steht nur in Abs 1; für Abs 2 (Störung, Pflichtverletzung)
gilt § 22 Abs 1 VStG (`NOR40147707`): eine gerichtlich strafbare Tat ist keine Verwaltungsübertretung. `none` vor dem 27. September 2003 und
für eine gerichtlich strafbare Tat nach Abs 2 vor dem 1. Juli 2013 (frühere Fassung des § 22 VStG nicht modelliert). -/
def strafe (stichtag : Datum) (t : Tatbestand) (gerichtlichStrafbar : Bool) : Option Strafe :=
  if !gilt ⟨2003, 9, 27⟩ stichtag then none
  else match t with
    | .zeichen | .anordnung | .organbehinderung => some (.uebertretung ⟨220000, 42⟩)
    | .stoerung | .pflichtverletzung =>
      if !gerichtlichStrafbar then some (.uebertretung ⟨7300, 14⟩)
      else if gilt ⟨2013, 7, 1⟩ stichtag then some .gerichtlich else none

/-! ## Sätze und Beispiele -/

/-- Verkauf: 1000 m² genehmigungsfrei, 1001 m² nicht; Tausch immer frei, Belastung nie. -/
theorem bgld_schwelle_grenze :
    genehmigungNoetig ⟨2026, 12, 26⟩ .veraeusserung 1000 = some false ∧
    genehmigungNoetig ⟨2026, 12, 26⟩ .veraeusserung 1001 = some true ∧
    genehmigungNoetig ⟨2026, 12, 26⟩ .tausch 50000 = some false ∧
    genehmigungNoetig ⟨2026, 12, 26⟩ .belastung 1 = some true ∧
    genehmigungNoetig ⟨2003, 9, 26⟩ .veraeusserung 1 = none := by decide

/-- Ein Tausch braucht nie die Genehmigung, die Belastung immer (für jede Fläche, ab der Fassung). -/
theorem tausch_frei_belastung_nicht (s : Datum) (f : Nat) (h : gilt ⟨2003, 9, 27⟩ s = true) :
    genehmigungNoetig s .tausch f = some false ∧ genehmigungNoetig s .belastung f = some true := by
  simp [genehmigungNoetig, h]

/-- Frühjahr 2020: am 6. März zugestellt wird noch gerechnet (Ende Freitag, 20. März), ab dem 7. März nicht. -/
example : (kostenantragRechtzeitig ⟨2020, 3, 6⟩ ⟨2020, 3, 20⟩ = some true) ∧ kostenantragRechtzeitig ⟨2020, 3, 7⟩ ⟨2020, 3, 23⟩ = none ∧
    kostenantragRechtzeitig ⟨2020, 4, 30⟩ ⟨2020, 5, 14⟩ = none ∧ kostenantragRechtzeitig ⟨2020, 5, 1⟩ ⟨2020, 5, 15⟩ = some true := by decide +kernel

example : erteilenDarf .nein .ja = .nein ∧ erteilenDarf .ja .nein = .nein ∧ erteilenDarf .ja .ja = .offen ∧
    erteilenDarf .offen .ja = .offen := by decide

/-- Teilungsantrag: genau zwei Drittel der Anteile genügen (200 von 300), 199 nicht. -/
theorem bgld_zweidrittel_grenze :
    teilungsantragGenuegt ⟨2026, 12, 26⟩ 300 200 = some true ∧ teilungsantragGenuegt ⟨2026, 12, 26⟩ 300 199 = some false ∧
    teilungsantragGenuegt ⟨2026, 12, 26⟩ 100 101 = none ∧ teilungsantragGenuegt ⟨1970, 10, 21⟩ 3 2 = none := by decide

/-- Sonderteilung: stimmen zwei von drei Köpfen mit nur 40 von 100 Anteilen zu, ist der Ausgang offen (Lesart). -/
theorem sonderteilung_offen :
    sonderteilungZustimmung ⟨2026, 12, 26⟩ ⟨3, 2, 100, 40⟩ = some .offen ∧
    sonderteilungZustimmung ⟨2026, 12, 26⟩ ⟨3, 2, 100, 70⟩ = some .ja ∧
    sonderteilungZustimmung ⟨2026, 12, 26⟩ ⟨3, 1, 100, 40⟩ = some .nein := by decide

example : zuGenehmigen ⟨2026, 12, 26⟩ .mitglied false false false = some true ∧
    zuGenehmigen ⟨2026, 12, 26⟩ .mitglied true false false = none ∧
    zuGenehmigen ⟨2026, 12, 26⟩ .agrargemeinschaft false false false = some true ∧
    zuGenehmigen ⟨2026, 12, 26⟩ .andere false false true = some true ∧
    zuGenehmigen ⟨2026, 12, 26⟩ .andere false false false = none := by decide

example : anzeigepflicht ⟨2026, 12, 26⟩ .mitglied false = some true ∧ anzeigepflicht ⟨2026, 12, 26⟩ .mitglied true = some false ∧
    anzeigepflicht ⟨2026, 12, 26⟩ .andere false = some false ∧ anzeigepflicht ⟨2020, 12, 31⟩ .mitglied false = none := by decide

example : versagungWegenErwerbPreis ⟨2026, 12, 26⟩ 500000 500000 = some .offen ∧
    versagungWegenErwerbPreis ⟨2026, 12, 26⟩ 499999 500000 = some .nein := by decide

/-- Sechs Wochen ab dem 13. November 2026 sind der 25. Dezember (Feiertag); die Erklärung ist bis Montag, den 28. Dezember, rechtzeitig. -/
theorem vorkauf_frist_grenze :
    vorkaufRechtzeitig ⟨2026, 11, 13⟩ ⟨2026, 12, 28⟩ none = some .ja ∧
    vorkaufRechtzeitig ⟨2026, 11, 13⟩ ⟨2026, 12, 29⟩ none = some .nein ∧
    vorkaufRechtzeitig ⟨2026, 11, 13⟩ ⟨2026, 11, 12⟩ none = some .offen ∧
    vorkaufRechtzeitig ⟨2026, 11, 13⟩ ⟨2027, 1, 15⟩ (some ⟨2027, 1, 15⟩) = some .ja ∧
    vorkaufRechtzeitig ⟨2026, 11, 13⟩ ⟨2026, 12, 20⟩ (some ⟨2026, 12, 1⟩) = some .ja ∧
    vorkaufRechtzeitig ⟨2020, 12, 1⟩ ⟨2020, 12, 2⟩ none = none := by decide +kernel

/-- **Rechtsprechungssatz** (VwGH 2009/07/0040, ECLI:AT:VWGH:2010:2009070040.X01): Auch eine rechtzeitige Erklärung übt das Vorkaufsrecht
ohne Zahlungsangebot nicht aus. -/
theorem erklaerung_ohne_angebot_genuegt_nicht :
    vorkaufRechtzeitig ⟨2026, 11, 13⟩ ⟨2026, 12, 1⟩ none = some .ja ∧
    vorkaufAusgeuebt ⟨2026, 11, 13⟩ ⟨2026, 12, 1⟩ none none = some .nein ∧
    vorkaufAusgeuebt ⟨2026, 11, 13⟩ ⟨2026, 12, 1⟩ (some ⟨2026, 12, 28⟩) none = some .offen ∧
    vorkaufAusgeuebt ⟨2026, 11, 13⟩ ⟨2026, 12, 1⟩ (some ⟨2026, 12, 29⟩) none = some .nein ∧
    vorkaufAusgeuebt ⟨2020, 12, 1⟩ ⟨2020, 12, 2⟩ none none = none := by decide +kernel

example : ruecktrittRechtzeitig ⟨2026, 1, 1⟩ ⟨2026, 2, 2⟩ = some .ja ∧
    ruecktrittRechtzeitig ⟨2026, 1, 1⟩ ⟨2026, 2, 3⟩ = some .nein ∧
    kostenantragRechtzeitig ⟨2026, 12, 11⟩ ⟨2026, 12, 28⟩ = some true ∧
    kostenantragRechtzeitig ⟨2026, 12, 11⟩ ⟨2026, 12, 29⟩ = some false := by decide +kernel

/-- Eine gerichtlich strafbare Tat nach Abs 1 bleibt Verwaltungsübertretung, mit demselben Rahmen. Ausgewiesen: entfaltet im Wesentlichen nur die Definition. -/
theorem bgld_gericht_bleibt_uebertretung (s : Datum) (g : Bool) :
    strafe s .zeichen g = strafe s .zeichen false ∧ strafe s .anordnung g = strafe s .anordnung false ∧
    strafe s .organbehinderung g = strafe s .organbehinderung false := ⟨rfl, rfl, rfl⟩

/-- Störung und Pflichtverletzung haben den niedrigen Rahmen und treten hinter das Gericht zurück. -/
theorem stoerung_niedriger_rahmen :
    strafe ⟨2026, 12, 26⟩ .stoerung false = some (.uebertretung ⟨7300, 14⟩) ∧
    strafe ⟨2026, 12, 26⟩ .stoerung true = some .gerichtlich ∧
    strafe ⟨2026, 12, 26⟩ .pflichtverletzung false = some (.uebertretung ⟨7300, 14⟩) ∧
    strafe ⟨2026, 12, 26⟩ .zeichen true = some (.uebertretung ⟨220000, 42⟩) ∧
    strafe ⟨2012, 1, 1⟩ .stoerung true = none ∧ strafe ⟨2003, 9, 26⟩ .zeichen false = none := by decide

example : einbeziehungZeitlich ⟨2026, 12, 26⟩ true true = some false ∧ einbeziehungZeitlich ⟨2026, 12, 26⟩ false true = some true ∧
    ausscheidung ⟨2026, 12, 26⟩ .offen = some .offen ∧ einstellungZulaessig ⟨2026, 12, 26⟩ .ja = some .ja ∧
    beitragNachEinstellung ⟨2026, 12, 26⟩ .nein = some .nein := by decide

example : bewilligungNoetig ⟨2026, 12, 26⟩ true true false .benuetzungsart = some true ∧
    bewilligungNoetig ⟨2026, 12, 26⟩ true true true .benuetzungsart = some false ∧
    bewilligungNoetig ⟨2026, 12, 26⟩ true true false .sonstiges = some false ∧
    geldabfindungAuszahlung ⟨2026, 12, 26⟩ true true = some .direkt ∧
    lastSchicksal ⟨2026, 12, 26⟩ .dienstbarkeitOderReallast true .ja = some .aufrechtZuhalten := by decide

end AustrianLawLean.BgldFLG.Wirkungen
