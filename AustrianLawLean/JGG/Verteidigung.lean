import AustrianLawLean.JGG.Vollzug

/-!
# Vernehmung, Vertrauensperson, medizinische Untersuchung und notwendige Verteidigung (§§ 36a, 37, 37a, 39 JGG 1988)

Fassung: RIS, geltende Fassung am 23. Dezember 2026, CC BY 4.0, JGG 1988 (Gesetzesnummer `10002825`): § 36a (`NOR40221684`), § 37 (`NOR40221717`), § 37a (`NOR40221685`), § 39 (`NOR40221718`).

Frühere Fassungen zum Vergleich: § 37 (`NOR40221687`), § 39 (`NOR40093034`), jeweils bis 31. Mai 2020.

Zitate:
* **§ 36a JGG 1988** (`NOR40221684`):
  * § 36a Abs 1: „Die Vernehmung eines jugendlichen Beschuldigten ist in einer Art und Weise durchzuführen, die seinem Alter und seinem Entwicklungs- und Bildungsstand Rechnung trägt.“
  * § 36a Abs 2: „Von der Vernehmung eines jugendlichen Beschuldigten durch Kriminalpolizei oder Staatsanwaltschaft ist neben einem Protokoll (§ 96 StPO) auch eine Ton- und Bildaufnahme anzufertigen, soweit der jugendliche Beschuldigte keinen Verteidiger beizieht und auch kein gesetzlicher Vertreter oder eine andere Person des Vertrauens anwesend ist.“
  * § 36a Abs 3: „Ist eine Ton- und Bildaufnahme aufgrund eines unüberwindbaren technischen Problems nicht möglich, so kann die Vernehmung ausschließlich in einem Protokoll dokumentiert (§ 96 StPO) werden, sofern angemessene Anstrengungen zur Behebung des Problems unternommen wurden und eine Verschiebung der Befragung wegen der Dringlichkeit der Ermittlungen untunlich wäre.“
  * § 36a Abs 4 Satz 1: „Die Daten einer Ton- und Bildaufnahme sind nur so lange aufzubewahren, als dies für die Zwecke des Strafverfahrens erforderlich ist.“
  * § 36a Abs 4 Satz 2: „Sie sind unmittelbar nachdem das Verfahren nicht bloß vorläufig eingestellt wurde oder nach Rechtskraft des Urteils zu löschen, jedenfalls aber fünf Jahre nach dem Tag der Aufnahme.“
  * § 36a Abs 4 Satz 3: „Hat die Kriminalpolizei die Aufnahmen angefertigt, so sind die Daten nach ihrer Übermittlung an die Staatsanwaltschaft bei der Kriminalpolizei zu löschen.“
* **§ 37 JGG 1988** (`NOR40221717`):
  * § 37 Abs 1 Satz 1: „Ein Jugendlicher muss bei seiner Vernehmung (§ 164 StPO) im Fall der Festnahme oder Vorführung zur sofortigen Vernehmung (§ 153 Abs. 3 StPO), bei einer Tatrekonstruktion (§ 149 Abs. 1 Z 2 StPO) und bei einer Gegenüberstellung (§ 163 StPO) durch einen Verteidiger vertreten sein.“
  * § 37 Abs 1 Satz 2: „In den übrigen Fällen einer Vernehmung ist, soweit der Jugendliche nicht durch einen Verteidiger vertreten ist, eine Person seines Vertrauens beizuziehen oder, wenn eine solche Beiziehung mangels Verfügbarkeit einer geeigneten Person binnen angemessener Frist nicht möglich ist, die Vernehmung in Bild und Ton aufzuzeichnen (§ 36a Abs. 2 bis 4).“
  * § 37 Abs 1 Satz 3: „Über diese Rechte ist der Jugendliche in der Rechtsbelehrung (§ 50 StPO) und in der Ladung (§ 153 Abs. 2 StPO), spätestens jedoch vor Beginn der Vernehmung (§ 164 Abs. 1 und 2 StPO) zu informieren.“
  * § 37 Abs 1 Satz 4: „§ 164 Abs. 2 fünfter Satz StPO gilt nicht.“
  * § 37 Abs 2: „Als Vertrauensperson des Jugendlichen kommen sein gesetzlicher Vertreter, ein Erziehungsberechtigter, ein Angehöriger, ein Lehrer, ein Erzieher oder ein Vertreter des Kinder- und Jugendhilfeträgers, der Jugendgerichtshilfe oder der Bewährungshilfe in Betracht.“
  * § 37 Abs 3: „§ 160 Abs. 2 dritter und vierter Satz StPO gilt sinngemäß.“
* **§ 37a JGG 1988** (`NOR40221685`):
  * § 37a Abs 1 Satz 1: „Zur Bestimmung des Alters des Beschuldigten ist eine körperliche Untersuchung (§ 117 Z 4 StPO) zulässig, wenn die Altersbestimmung auf andere Weise erheblich weniger Erfolg versprechend oder wesentlich aufwändiger wäre.“
  * § 37a Abs 1 Satz 2: „Die körperliche Untersuchung darf nicht außer Verhältnis zur Bedeutung der Sache oder zu der im Fall einer Verurteilung zu erwartenden Strafe stehen.“
  * § 37a Abs 2: „Wurde ein Jugendlicher festgenommen oder in Untersuchungshaft genommen, so ist er unbeschadet der §§ 132 Abs. 5 und 153 StVG sowie § 182 Abs. 4 StPO auf sein Verlangen, das Verlangen seines gesetzlichen Vertreters oder seines Verteidigers unverzüglich von einem Arzt zu untersuchen, ob er auf Grund seiner allgemeinen geistigen und körperlichen Verfassung der Vernehmung, anderen Ermittlungshandlungen oder den zu seinen Lasten ergriffenen oder beabsichtigten Maßnahmen gewachsen ist.“
  * § 37a Abs 3 Satz 1: „§ 123 Abs. 3 und 5 bis 7 StPO sind anzuwenden.“
  * § 37a Abs 3 Satz 2: „Die Ergebnisse der medizinischen Untersuchung sind schriftlich festzuhalten.“
* **§ 39 JGG 1988** (`NOR40221718`):
  * § 39 Abs 1 Satz 1: „In folgenden Fällen muss ein jugendlicher Beschuldigter durch einen Verteidiger vertreten sein:“
  * § 39 Abs 1 Z 1: „im gesamten Verfahren wegen eines Verbrechens (§ 17 Abs. 1 StGB) ab dem Zeitpunkt, zu dem er über das gegen ihn geführte Ermittlungsverfahren, den Tatverdacht und seine Rechte zu informieren ist (§ 50 Abs. 1 StPO),“
  * § 39 Abs 1 Z 2: „in Verfahren wegen eines Vergehens, wenn in einem Ermittlungsverfahren nach Einlangen eines Berichts (§ 100 StPO) weitere Ermittlungen in Auftrag gegeben oder durchgeführt werden,“
  * § 39 Abs 1 Z 3: „bei einer Gegenüberstellung (§ 163 StPO),“
  * § 39 Abs 1 Z 4: „in der Hauptverhandlung bei sonstiger Nichtigkeit,“
  * § 39 Abs 1 Z 5: „für das Rechtsmittelverfahren auf Grund einer Anmeldung einer Berufung oder einer Nichtigkeitsbeschwerde.“
  * § 39 Abs 2: „Wenn für seine Verteidigung in den Fällen des Abs. 1 nicht anderweitig gesorgt ist, ist dem jugendlichen Beschuldigten von Amts wegen ein Verteidiger beizugeben, dessen Kosten er zu tragen hat (Amtsverteidiger – § 61 Abs. 3 zweiter Satz StPO); würde die Verpflichtung zur Zahlung der Verteidigungskosten sein Fortkommen erschweren oder liegen die Voraussetzungen des § 61 Abs. 2 erster Satz StPO vor, muss dem jugendlichen Beschuldigten von Amts wegen ein Verfahrenshilfeverteidiger beigegeben werden.“
  * § 39 Abs 3 Satz 1: „Sofern der jugendliche Beschuldigte nach der Festnahme oder nach der Vorführung zur sofortigen Vernehmung nicht einen frei gewählten Verteidiger beizieht, ist ihm unverzüglich die Beiziehung eines Verteidigers in Bereitschaft (§ 59 Abs. 4 StPO) zu ermöglichen, auf welches Recht er nicht verzichten kann.“
  * § 39 Abs 3 Satz 2: „Verweigert der jugendliche Beschuldigte diese Beiziehung, so hat die Kriminalpolizei den Verteidiger in Bereitschaft beizuziehen.“
  * § 39 Abs 3 Satz 3: „Die Kosten der Beiziehung und der Beiziehung zu der nach § 174 Abs. 1 StPO durchzuführenden Vernehmung hat der jugendliche Beschuldigte unter den Voraussetzungen des Abs. 2 nicht zu tragen.“
  * § 39 Abs 4 Satz 1: „Liegen in einem Ermittlungsverfahren die Voraussetzungen für eine notwendige Verteidigung vor, so hat die Kriminalpolizei oder die Staatsanwaltschaft den jugendlichen Beschuldigten und dessen gesetzlichen Vertreter mit der Aufforderung zur Vernehmung zu laden, binnen angemessener Frist einen Verteidiger zu bevollmächtigen oder die Beigebung eines Verfahrenshilfeverteidigers zu beantragen.“
  * § 39 Abs 4 Satz 2: „Wird kein Verteidiger bevollmächtigt, so hat die Kriminalpolizei der Staatsanwaltschaft darüber zu berichten (§ 100 StPO).“
  * § 39 Abs 4 Satz 3: „Die Staatsanwaltschaft hat die Akten dem Gericht zu übermitteln, das nach Abs. 2 vorzugehen hat.“
  * § 39 Abs 5: „Überschreitet der Jugendliche im Laufe des Verfahrens das achtzehnte Lebensjahr, bleibt die Beigebung eines Verteidigers aufrecht.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

* **OGH RS0087018** (ältere Rechtslage, § 39 Abs 3): War eine Jugendliche in der Hauptverhandlung nicht verteidigt, ist der Schuldspruch nichtig.
* **OGH RS0087055** (ältere Rechtslage, § 39 Z 1): nicht modelliert.

## Spannungen

* § 39 Abs 1 Z 4 nennt als einzige Ziffer die Nichtigkeit. Für die übrigen Ziffern sagt der Text keine Folge.
* § 37 Abs 2 zählt auf, wer als Vertrauensperson »in Betracht« kommt, ohne die Aufzählung abzuschließen: für andere Personen ist das Ergebnis offen.

## Annahmen

* `alterBeiHandlung` in vollendeten Jahren; bei Zweifel über das Alter `none` (§ 1 Abs 2 JGG).

## Nicht modelliert

* Die Fassungen vor dem 1. Juni 2020; die Verfahrensschritte der Belehrung und Ladung; §§ 123, 160 und 164 StPO.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 36a, 37, 37a, 39 JGG 1988, §§ 50, 96, 163, 164 StPO, OGH RS0087018 | `jggVerteidigung_verbrechen`, `jggVernehmung_beispiele`, `jggLoeschung_fuenf_jahre`

namespace AustrianLawLean.JGG.Verteidigung

open Grundlagen Grundlagen.Wertung
open AustrianLawLean.JGG.Geltung

/-! ## § 39: Notwendige Verteidigung -/

/-- Die Lage, in der nach der Verteidigung gefragt wird. -/
inductive Lage39 where
  /-- Im Ermittlungs- oder Hauptverfahren außerhalb der folgenden Lagen. -/
  | sonst
  | gegenueberstellung
  | hauptverhandlung
  | rechtsmittelverfahrenNachAnmeldung
  deriving DecidableEq, Repr

/-- § 39 Abs 1 und 5: Muss eine Verteidigung vertreten sein? Jugendliche (bei Zweifel ebenfalls) oder wer als Jugendliche oder Jugendlicher schon eine Beigebung hat (Abs 5); Z 1: Verbrechen ab der Informationspflicht nach § 50 Abs 1 StPO; Z 2: Vergehen, wenn nach einem Bericht weitere Ermittlungen laufen; Z 3 bis 5. `none`: vor dem 1. Juni 2020.
    @key p39/abs1/satz1, p39/abs1/z1, p39/abs1/z2, p39/abs1/z3, p39/abs1/z4, p39/abs1/z5, p39/abs5 -/
def notwendig39 (alterBeiHandlung : Option Nat) (tag : Datum) (schonBeigegeben verbrechen abInformationNach50 vergehenMitWeiterenErmittlungen : Bool) (lage : Lage39) : Option Bool :=
  if !gilt .bgbl20_2020 tag then none
  else if schonBeigegeben && !jugendlicherBeschuldigter alterBeiHandlung then some true
  else some (jugendlicherBeschuldigter alterBeiHandlung &&
    ((verbrechen && abInformationNach50) || (!verbrechen && vergehenMitWeiterenErmittlungen) ||
      lage == .gegenueberstellung || lage == .hauptverhandlung || lage == .rechtsmittelverfahrenNachAnmeldung))

/-- § 39 Abs 1 Z 4: Nichtigkeit droht nur in der Hauptverhandlung.
    @key p39/abs1/z4 -/
def nichtigkeit39 (alterBeiHandlung : Option Nat) (lage : Lage39) (vertreten : Bool) : Bool :=
  jugendlicherBeschuldigter alterBeiHandlung && lage == .hauptverhandlung && !vertreten

/-- Art der von Amts wegen beigegebenen Verteidigung. -/
inductive Beigebung39 where
  /-- Anderweitig gesorgt: keine Beigebung. -/
  | keine
  /-- Amtsverteidiger auf Kosten des Jugendlichen. -/
  | amtsverteidiger
  | verfahrenshilfe
  | offen
  deriving DecidableEq, Repr

/-- § 39 Abs 2: Wer wird beigegeben? Verfahrenshilfe, wenn die Kosten das Fortkommen erschweren oder § 61 Abs 2 Satz 1 StPO erfüllt ist; sonst Amtsverteidiger.
    @key p39/abs2 -/
def beigebung39 (anderweitigGesorgt : Bool) (kostenErschwerenFortkommen voraussetzungenNach61Abs2 : Wertung) : Beigebung39 :=
  if anderweitigGesorgt then .keine
  else match Wertung.oder kostenErschwerenFortkommen voraussetzungenNach61Abs2 with
    | .ja => .verfahrenshilfe
    | .nein => .amtsverteidiger
    | .offen => .offen

/-- § 39 Abs 3 Satz 1 und 2: Ist nach Festnahme oder Vorführung ein Bereitschaftsverteidiger beizuziehen? Ja, wenn kein frei gewählter; Verzicht ist nicht möglich und eine Weigerung ändert nichts, beides ist darum keine Eingabe.
    @key p39/abs3/satz1, p39/abs3/satz2 -/
def bereitschaftsverteidiger39 (alterBeiHandlung : Option Nat) (festgenommenOderVorgefuehrt gewaehlterVerteidiger : Bool) : Bool :=
  jugendlicherBeschuldigter alterBeiHandlung && festgenommenOderVorgefuehrt && !gewaehlterVerteidiger

/-- § 39 Abs 3 Satz 3: Kosten trägt der Jugendliche nicht unter den Voraussetzungen des Abs 2 (Verfahrenshilfe).
    @key p39/abs3/satz3 -/
def bereitschaftskostenTraegtJugendlicher39 (kostenErschwerenFortkommen voraussetzungenNach61Abs2 : Wertung) : Wertung :=
  Wertung.nicht (Wertung.oder kostenErschwerenFortkommen voraussetzungenNach61Abs2)

/-- § 39 Abs 4 Satz 1: Bei notwendiger Verteidigung im Ermittlungsverfahren ist mit der Aufforderung, eine Verteidigung zu bevollmächtigen, zu laden.
    @key p39/abs4/satz1 -/
def ladungMitAufforderung39 (ermittlungsverfahren notwendig : Bool) : Bool := ermittlungsverfahren && notwendig

/-- § 39 Abs 4 Satz 2: Wird niemand bevollmächtigt, berichtet die Kriminalpolizei der Staatsanwaltschaft.
    @key p39/abs4/satz2 -/
def berichtNach39 (ladungMitAufforderung verteidigerBevollmaechtigt : Bool) : Bool := ladungMitAufforderung && !verteidigerBevollmaechtigt

/- @nicht-modelliert p39/abs4/satz3: Übermittlung der Akten an das Gericht, das nach Abs 2 vorgeht; Verfahrensschritt. -/

/-! ## § 37: Beiziehung bei der Vernehmung -/

/-- Anlass der Vernehmung. -/
inductive Vernehmungsart where
  | festnahmeOderVorfuehrung | tatrekonstruktion | gegenueberstellung | sonstige
  deriving DecidableEq, Repr

/-- Was bei der Vernehmung eines Jugendlichen nötig ist. -/
inductive Beiziehung37 where
  | verteidiger
  | verteidigerVorhanden
  | vertrauensperson
  | bildUndTonAufzeichnung
  deriving DecidableEq, Repr

/-- § 37 Abs 1 Satz 1 und 2: Verteidiger bei Festnahme oder Vorführung, Tatrekonstruktion und Gegenüberstellung (auch wenn § 39 ihn verlangt, `notwendigNach39`); sonst Vertrauensperson, wenn kein Verteidiger vertritt, oder, ist keine geeignete Person in angemessener Frist verfügbar, Aufzeichnung. `none`: vor dem 1. Juni 2020 oder nicht jugendlich.
    @key p37/abs1/satz1, p37/abs1/satz2 -/
def beiziehung37 (alterBeiHandlung : Option Nat) (tag : Datum) (art : Vernehmungsart) (notwendigNach39 verteidigtBereits vertrauenspersonRechtzeitigVerfuegbar : Bool) : Option Beiziehung37 :=
  if !gilt .bgbl20_2020 tag || !jugendlicherBeschuldigter alterBeiHandlung then none
  else some (if verteidigtBereits then .verteidigerVorhanden
    else if art != .sonstige || notwendigNach39 then .verteidiger
    else if vertrauenspersonRechtzeitigVerfuegbar then .vertrauensperson else .bildUndTonAufzeichnung)

/- @nicht-modelliert p37/abs1/satz3: Informationspflicht über die Rechte; Belehrung und Ladung. -/
/- @nicht-modelliert p37/abs1/satz4: Verweis, dass ein Satz des § 164 Abs 2 StPO nicht gilt. -/

/-- Wer als Vertrauensperson benannt wird. -/
inductive Person37 where
  | gesetzlicherVertreter | erziehungsberechtigter | angehoeriger | lehrer | erzieher
  | kinderUndJugendhilfe | jugendgerichtshilfe | bewaehrungshilfe | andere
  deriving DecidableEq, Repr

/-- § 37 Abs 2: Kommt die Person als Vertrauensperson in Betracht? Die genannten ja, für andere offen.
    @key p37/abs2 -/
def vertrauenspersonInBetracht37 : Person37 → Wertung
  | .andere => .offen
  | _ => .ja

/- @nicht-modelliert p37/abs3: Sinngemäße Anwendung zweier Sätze des § 160 Abs 2 StPO. -/

/-! ## § 36a: Ton- und Bildaufnahme -/

/- @nicht-modelliert p36a/abs1: Gebot altersgerechter Vernehmung ohne Bedingung. -/

/-- § 36a Abs 2 und 3: Muss Kriminalpolizei oder Staatsanwaltschaft bei der Vernehmung eines Jugendlichen auch in Bild und Ton aufnehmen? Nur ohne Verteidiger, gesetzlichen Vertreter und Vertrauensperson; bei unüberwindbarem technischem Problem genügt das Protokoll, wenn angemessene Anstrengungen unternommen wurden und ein Aufschub untunlich wäre. `none`: vor dem 1. Juni 2020 oder nicht jugendlich.
    @key p36a/abs2, p36a/abs3 -/
def aufzeichnung36a (alterBeiHandlung : Option Nat) (tag : Datum) (verteidiger vertreterOderVertrauensperson technischesProblemUnueberwindbar anstrengungenUnternommen aufschubUntunlich : Bool) : Option Bool :=
  if !gilt .bgbl20_2020 tag || !jugendlicherBeschuldigter alterBeiHandlung then none
  else some (!verteidiger && !vertreterOderVertrauensperson && !(technischesProblemUnueberwindbar && anstrengungenUnternommen && aufschubUntunlich))

/-- § 36a Abs 4 Satz 2: Spätester Löschtag: nach endgültiger Einstellung oder Rechtskraft (`verfahrensende`), jedenfalls aber fünf Jahre nach dem Tag der Aufnahme.
    @key p36a/abs4/satz2 -/
def loeschenSpaetestens36a (aufnahme : Datum) (verfahrensende : Option Datum) : Datum :=
  let grenze := aufnahme.plusJahre 5
  match verfahrensende with
  | some v => if v.lt grenze then v else grenze
  | none => grenze

/- @nicht-modelliert p36a/abs4/satz1: Grundsatz der Erforderlichkeit für die Aufbewahrung. -/
/- @nicht-modelliert p36a/abs4/satz3: Löschpflicht bei der Kriminalpolizei nach Übermittlung. -/

/-- **Satz (§ 36a Abs 4):** Höchstens fünf Jahre. -/
theorem jggLoeschung_fuenf_jahre :
    loeschenSpaetestens36a ⟨2026, 3, 10⟩ none = ⟨2031, 3, 10⟩ ∧
    loeschenSpaetestens36a ⟨2026, 3, 10⟩ (some ⟨2027, 1, 5⟩) = ⟨2027, 1, 5⟩ ∧
    loeschenSpaetestens36a ⟨2026, 3, 10⟩ (some ⟨2032, 1, 5⟩) = ⟨2031, 3, 10⟩ := by
  decide

/-! ## § 37a: Körperliche und medizinische Untersuchung -/

/-- § 37a Abs 1: Körperliche Untersuchung zur Altersbestimmung: nur wenn andere Wege erheblich weniger Erfolg versprechen oder wesentlich aufwändiger sind, und nicht außer Verhältnis. Gilt für Beschuldigte.
    @key p37a/abs1/satz1, p37a/abs1/satz2 -/
def altersUntersuchung37a (andereWegeErheblichWenigerErfolgversprechend wesentlichAufwaendiger ausserVerhaeltnis : Wertung) : Wertung :=
  Wertung.und (Wertung.oder andereWegeErheblichWenigerErfolgversprechend wesentlichAufwaendiger) (Wertung.nicht ausserVerhaeltnis)

/-- § 37a Abs 2: Festgenommene oder in Untersuchungshaft genommene Jugendliche sind auf ihr Verlangen oder das des gesetzlichen Vertreters oder der Verteidigung unverzüglich ärztlich zu untersuchen.
    @key p37a/abs2 -/
def aerztlicheUntersuchung37a (alterBeiHandlung : Option Nat) (inHaft verlangenJugendlich verlangenVertreter verlangenVerteidiger : Bool) : Bool :=
  jugendlicherBeschuldigter alterBeiHandlung && inHaft && (verlangenJugendlich || verlangenVertreter || verlangenVerteidiger)

/- @nicht-modelliert p37a/abs3/satz1: Verweis auf § 123 Abs 3 und 5 bis 7 StPO. -/
/- @nicht-modelliert p37a/abs3/satz2: Schriftliche Festhaltung der Ergebnisse. -/

/-! ## Beispiele -/

/-- **Satz (§ 39):** Beim Verbrechen ist ab der Information immer zu verteidigen; beim Vergehen ohne weitere Ermittlungen erst in Hauptverhandlung, Gegenüberstellung und Rechtsmittelverfahren; nach dem 18. Geburtstag bleibt eine Beigebung aufrecht. -/
theorem jggVerteidigung_verbrechen :
    notwendig39 (some 15) ⟨2024, 1, 1⟩ false true true false .sonst = some true ∧
    notwendig39 (some 15) ⟨2024, 1, 1⟩ false true false false .sonst = some false ∧
    notwendig39 (some 15) ⟨2024, 1, 1⟩ false false true false .sonst = some false ∧
    notwendig39 (some 15) ⟨2024, 1, 1⟩ false false true true .sonst = some true ∧
    notwendig39 (some 15) ⟨2024, 1, 1⟩ false false false false .hauptverhandlung = some true ∧
    notwendig39 (some 19) ⟨2024, 1, 1⟩ true false false false .sonst = some true ∧
    notwendig39 (some 19) ⟨2024, 1, 1⟩ false true true true .hauptverhandlung = some false ∧
    notwendig39 (some 15) ⟨2020, 5, 31⟩ false true true false .sonst = none := by
  decide

/-- **Beispiele (§§ 37, 36a):** -/
theorem jggVernehmung_beispiele :
    beiziehung37 (some 15) ⟨2024, 1, 1⟩ .sonstige false false true = some .vertrauensperson ∧
    beiziehung37 (some 15) ⟨2024, 1, 1⟩ .sonstige false false false = some .bildUndTonAufzeichnung ∧
    beiziehung37 (some 15) ⟨2024, 1, 1⟩ .festnahmeOderVorfuehrung false false true = some .verteidiger ∧
    beiziehung37 (some 15) ⟨2024, 1, 1⟩ .sonstige true false true = some .verteidiger ∧
    beiziehung37 (some 19) ⟨2024, 1, 1⟩ .sonstige false false true = none ∧
    aufzeichnung36a (some 15) ⟨2024, 1, 1⟩ false false false false false = some true ∧
    aufzeichnung36a (some 15) ⟨2024, 1, 1⟩ false true false false false = some false ∧
    aufzeichnung36a (some 15) ⟨2024, 1, 1⟩ false false true true false = some true := by
  decide

/-! ## Weitere Randfälle -/

/-- **Sätze (§ 39 Abs 1 bis 4):** -/
theorem jggNotwendig_tabelle :
    notwendig39 (some 15) ⟨2024, 1, 1⟩ false false false false .gegenueberstellung = some true ∧
    notwendig39 (some 15) ⟨2024, 1, 1⟩ false false false false .rechtsmittelverfahrenNachAnmeldung = some true ∧
    nichtigkeit39 (some 15) .hauptverhandlung false = true ∧ nichtigkeit39 (some 15) .hauptverhandlung true = false ∧
    nichtigkeit39 (some 15) .sonst false = false ∧ nichtigkeit39 (some 19) .hauptverhandlung false = false ∧
    beigebung39 true .ja .ja = .keine ∧ beigebung39 false .ja .nein = .verfahrenshilfe ∧ beigebung39 false .nein .ja = .verfahrenshilfe ∧
    beigebung39 false .nein .nein = .amtsverteidiger ∧ beigebung39 false .offen .nein = .offen ∧
    bereitschaftsverteidiger39 (some 15) true false = true ∧ bereitschaftsverteidiger39 (some 15) true true = false ∧
    bereitschaftsverteidiger39 (some 15) false false = false ∧ bereitschaftsverteidiger39 (some 19) true false = false ∧
    bereitschaftskostenTraegtJugendlicher39 .ja .nein = .nein ∧ bereitschaftskostenTraegtJugendlicher39 .nein .ja = .nein ∧
    bereitschaftskostenTraegtJugendlicher39 .nein .nein = .ja ∧
    ladungMitAufforderung39 true true = true ∧ ladungMitAufforderung39 true false = false ∧ ladungMitAufforderung39 false true = false ∧
    berichtNach39 true false = true ∧ berichtNach39 true true = false ∧ berichtNach39 false false = false := by
  decide

/-- **Sätze (§§ 36a, 37 Abs 2, 37a):** -/
theorem jggUntersuchung_tabelle :
    beiziehung37 (some 15) ⟨2024, 1, 1⟩ .sonstige false true true = some .verteidigerVorhanden ∧
    vertrauenspersonInBetracht37 .lehrer = .ja ∧ vertrauenspersonInBetracht37 .andere = .offen ∧
    aufzeichnung36a (some 19) ⟨2024, 1, 1⟩ false false false false false = none ∧
    aufzeichnung36a (some 15) ⟨2020, 5, 31⟩ false false false false false = none ∧
    aufzeichnung36a (some 15) ⟨2024, 1, 1⟩ true false false false false = some false ∧
    aufzeichnung36a (some 15) ⟨2024, 1, 1⟩ false false true true true = some false ∧
    aufzeichnung36a (some 15) ⟨2024, 1, 1⟩ false false true false true = some true ∧
    altersUntersuchung37a .ja .nein .nein = .ja ∧ altersUntersuchung37a .nein .ja .nein = .ja ∧
    altersUntersuchung37a .nein .nein .nein = .nein ∧ altersUntersuchung37a .ja .ja .ja = .nein ∧
    aerztlicheUntersuchung37a (some 15) true true false false = true ∧ aerztlicheUntersuchung37a (some 15) true false true false = true ∧
    aerztlicheUntersuchung37a (some 15) true false false true = true ∧ aerztlicheUntersuchung37a (some 15) true false false false = false ∧
    aerztlicheUntersuchung37a (some 15) false true true true = false ∧ aerztlicheUntersuchung37a (some 19) true true true true = false := by
  decide

end AustrianLawLean.JGG.Verteidigung
