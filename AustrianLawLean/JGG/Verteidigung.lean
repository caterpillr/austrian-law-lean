import AustrianLawLean.JGG.Vollzug
import AustrianLawLean.StPO.ZeugenvernehmungDurchfuehrung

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
* **§ 160 StPO** (`NOR40221673`, siehe `StPO.ZeugenvernehmungDurchfuehrung`):
  * § 160 Abs 2 Satz 3: „Als Vertrauensperson kann ausgeschlossen werden, wer der Mitwirkung an der Straftat verdächtig ist, wer als Zeuge vernommen wurde oder werden soll und wer sonst am Verfahren beteiligt ist oder besorgen lässt, dass seine Anwesenheit den Zeugen an einer freien und vollständigen Aussage beeinflussen könnte.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

* **OGH RS0087018** (ältere Rechtslage, § 39 Abs 3): War eine Jugendliche in der Hauptverhandlung nicht verteidigt, ist der Schuldspruch nichtig.
* **OGH RS0087055** (ältere Rechtslage, § 39 Z 1): nicht modelliert.

## Spannungen

* § 39 Abs 1 Z 4 nennt als einzige Ziffer die Nichtigkeit. Für die übrigen Ziffern sagt der Text keine Folge.
* § 37 Abs 2 zählt auf, wer als Vertrauensperson „in Betracht“ kommt, ohne die Aufzählung abzuschließen: für andere Personen ist das Ergebnis offen.

## Annahmen

* `alterBeiHandlung` in vollendeten Jahren; bei Zweifel über das Alter `none` (§ 1 Abs 2 JGG). Die Funktionen antworten ab 1. Juni 2020; für Personen, die die Bestimmung nicht erfasst, `nichtGeregelt` (dann die StPO).
* § 39 verlangt, dass die Person ‚vertreten‘ ist, nicht dass der Verteidiger bei jeder Vernehmung anwesend ist; die Anwesenheit verlangt § 37 Abs 1 Satz 1 bei Festnahme oder Vorführung, Tatrekonstruktion und Gegenüberstellung.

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
def notwendig39 (alterBeiHandlung : Option Nat) (tag : Datum) (schonBeigegeben verbrechen abInformationNach50 vergehenMitWeiterenErmittlungen : Bool) (lage : Lage39) : Option (Jgg Bool) :=
  if !gilt .bgbl20_2020 tag then none
  else some (match jugendBeiHandlung tag alterBeiHandlung with
    | .nein => if schonBeigegeben then .geregelt true else .nichtGeregelt
    | w => Jgg.aus w ((verbrechen && abInformationNach50) || (!verbrechen && vergehenMitWeiterenErmittlungen) ||
      lage == .gegenueberstellung || lage == .hauptverhandlung || lage == .rechtsmittelverfahrenNachAnmeldung))

/-- § 39 Abs 1 Z 4: Nichtigkeit droht nur in der Hauptverhandlung. `none`: vor dem 1. Juni 2020.
    @key p39/abs1/z4 -/
def nichtigkeit39 (alterBeiHandlung : Option Nat) (tag : Datum) (lage : Lage39) (vertreten : Bool) : Option (Jgg Bool) :=
  if !gilt .bgbl20_2020 tag then none
  else some (Jgg.aus (jugendBeiHandlung tag alterBeiHandlung) (lage == .hauptverhandlung && !vertreten))

/-- Art der von Amts wegen beigegebenen Verteidigung. -/
inductive Beigebung39 where
  /-- Anderweitig gesorgt: keine Beigebung. -/
  | keine
  /-- Amtsverteidiger auf Kosten des Jugendlichen. -/
  | amtsverteidiger
  | verfahrenshilfe
  | offen
  deriving DecidableEq, Repr

/-- § 39 Abs 2: Wer wird beigegeben? Verfahrenshilfe, wenn die Kosten das Fortkommen erschweren oder § 61 Abs 2 Satz 1 StPO erfüllt ist; sonst Amtsverteidiger. `none`: vor dem 1. Juni 2020.
    @key p39/abs2 -/
def beigebung39 (alterBeiHandlung : Option Nat) (tag : Datum) (anderweitigGesorgt : Bool) (kostenErschwerenFortkommen voraussetzungenNach61Abs2 : Wertung) : Option (Jgg Beigebung39) :=
  if !gilt .bgbl20_2020 tag then none
  else some (Jgg.aus (jugendBeiHandlung tag alterBeiHandlung) (if anderweitigGesorgt then .keine
    else match Wertung.oder kostenErschwerenFortkommen voraussetzungenNach61Abs2 with
      | .ja => .verfahrenshilfe
      | .nein => .amtsverteidiger
      | .offen => .offen))

/-- § 39 Abs 3 Satz 1 und 2: Ist nach Festnahme oder Vorführung ein Bereitschaftsverteidiger beizuziehen? Ja, wenn kein frei gewählter; Verzicht ist nicht möglich und eine Weigerung ändert nichts, beides ist darum keine Eingabe. `none`: vor dem 1. Juni 2020.
    @key p39/abs3/satz1, p39/abs3/satz2 -/
def bereitschaftsverteidiger39 (alterBeiHandlung : Option Nat) (tag : Datum) (festgenommenOderVorgefuehrt gewaehlterVerteidiger : Bool) : Option (Jgg Bool) :=
  if !gilt .bgbl20_2020 tag then none
  else some (Jgg.aus (jugendBeiHandlung tag alterBeiHandlung) (festgenommenOderVorgefuehrt && !gewaehlterVerteidiger))

/-- § 39 Abs 3 Satz 3: Kosten trägt der Jugendliche nicht unter den Voraussetzungen des Abs 2 (Verfahrenshilfe). `none`: vor dem 1. Juni 2020.
    @key p39/abs3/satz3 -/
def bereitschaftskostenTraegtJugendlicher39 (alterBeiHandlung : Option Nat) (tag : Datum) (kostenErschwerenFortkommen voraussetzungenNach61Abs2 : Wertung) : Option (Jgg Wertung) :=
  if !gilt .bgbl20_2020 tag then none
  else some (Jgg.aus (jugendBeiHandlung tag alterBeiHandlung) (Wertung.nicht (Wertung.oder kostenErschwerenFortkommen voraussetzungenNach61Abs2)))

/-- § 39 Abs 4 Satz 1: Bei notwendiger Verteidigung (`notwendig39`) im Ermittlungsverfahren ist mit der Aufforderung, eine Verteidigung zu bevollmächtigen, zu laden.
    @key p39/abs4/satz1 -/
def ladungMitAufforderung39 (ermittlungsverfahren : Bool) : Jgg Bool → Jgg Bool
  | .geregelt n => .geregelt (ermittlungsverfahren && n)
  | x => x

/-- § 39 Abs 4 Satz 2: Wird niemand bevollmächtigt, berichtet die Kriminalpolizei der Staatsanwaltschaft.
    @key p39/abs4/satz2 -/
def berichtNach39 (ladungMitAufforderung : Jgg Bool) (verteidigerBevollmaechtigt : Bool) : Jgg Bool :=
  match ladungMitAufforderung with
  | .geregelt l => .geregelt (l && !verteidigerBevollmaechtigt)
  | x => x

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

/-- § 37 Abs 1 Satz 1 und 2: Verteidiger bei Festnahme oder Vorführung, Tatrekonstruktion und Gegenüberstellung; bei anderen Vernehmungen, wenn kein Verteidiger vertritt, eine Vertrauensperson oder, ist keine geeignete Person in angemessener Frist verfügbar, die Aufzeichnung. Dass beim Verbrechen eine Verteidigung bestellt sein muss (§ 39 Abs 1 Z 1), ändert an der Beiziehung nichts: § 39 verlangt ‚vertreten‘, nicht anwesend. Jugendliche und nach § 46a Abs 2 (bis 31. Dezember 2022 auch für Satz 1) junge Erwachsene. `none`: vor dem 1. Juni 2020.
    @key p37/abs1/satz1, p37/abs1/satz2 -/
def beiziehung37 (alterBeiTat : Nat) (alterBeiHandlung : Option Nat) (tag : Datum) (art : Vernehmungsart) (verteidigtBereits vertrauenspersonRechtzeitigVerfuegbar : Bool) : Option (Jgg Beiziehung37) :=
  if !gilt .bgbl20_2020 tag then none
  else some (Jgg.aus (jugendOderJunge .p37abs1 alterBeiTat alterBeiHandlung tag) (if verteidigtBereits then .verteidigerVorhanden
    else if art != .sonstige then .verteidiger
    else if vertrauenspersonRechtzeitigVerfuegbar then .vertrauensperson else .bildUndTonAufzeichnung))

/- @nicht-modelliert p37/abs1/satz3: Informationspflicht über die Rechte; Belehrung und Ladung. -/
/- @nicht-modelliert p37/abs1/satz4: Verweis, dass ein Satz des § 164 Abs 2 StPO nicht gilt. -/

/-- Wer als Vertrauensperson benannt wird. -/
inductive Person37 where
  | gesetzlicherVertreter | erziehungsberechtigter | angehoeriger | lehrer | erzieher
  | kinderUndJugendhilfe | jugendgerichtshilfe | bewaehrungshilfe | andere
  deriving DecidableEq, Repr

/-- Ergebnis zur Vertrauensperson. -/
inductive Vertrauensperson37 where
  | inBetracht
  /-- § 160 Abs 2 Satz 3 StPO (mit § 37 Abs 3 JGG): Ermessen, die Person auszuschließen. -/
  | kannAusgeschlossenWerden
  | offen
  deriving DecidableEq, Repr

/-- § 37 Abs 2 und 3: Kommt die Person als Vertrauensperson in Betracht? Die genannten Personen ja, andere offen (die Aufzählung ist nicht abschließend). Wer der Mitwirkung verdächtig, als Zeuge vernommen oder vorgesehen, sonst am Verfahren beteiligt ist oder eine Beeinflussung besorgen lässt, kann ausgeschlossen werden (`StPO.ZeugenvernehmungDurchfuehrung.ausschlussDerVertrauensperson`, sinngemäß auf die Vernehmung der oder des Jugendlichen; RS0109957). Jugendliche und nach § 46a Abs 2 junge Erwachsene. `none`: vor dem 1. Jänner 2016.
    @key p37/abs2, p37/abs3 -/
def vertrauenspersonInBetracht37 (alterBeiTat : Nat) (alterBeiHandlung : Option Nat) (tag : Datum) (person : Person37)
    (verdaechtigDerMitwirkung zeugeOderWirdZeuge sonstBeteiligt beeinflussungZuBesorgen : Wertung) : Option (Jgg Vertrauensperson37) :=
  if !gilt .bgbl154_2015 tag then none
  else some (Jgg.aus (jugendOderJunge .p37abs2und3 alterBeiTat alterBeiHandlung tag)
    (match StPO.ZeugenvernehmungDurchfuehrung.ausschlussDerVertrauensperson verdaechtigDerMitwirkung zeugeOderWirdZeuge sonstBeteiligt beeinflussungZuBesorgen with
     | .besteht => .kannAusgeschlossenWerden
     | .offen => .offen
     | _ => if person = .andere then .offen else .inBetracht))

/-! ## § 36a: Ton- und Bildaufnahme -/

/- @nicht-modelliert p36a/abs1: Gebot altersgerechter Vernehmung ohne Bedingung. -/

/-- § 36a Abs 2 und 3: Muss Kriminalpolizei oder Staatsanwaltschaft bei der Vernehmung eines Jugendlichen auch in Bild und Ton aufnehmen? Nur ohne Verteidiger, gesetzlichen Vertreter und Vertrauensperson; bei unüberwindbarem technischem Problem genügt das Protokoll, wenn angemessene Anstrengungen unternommen wurden und ein Aufschub untunlich wäre. `none`: vor dem 1. Juni 2020.
    @key p36a/abs2, p36a/abs3 -/
def aufzeichnung36a (alterBeiHandlung : Option Nat) (tag : Datum) (verteidiger vertreterOderVertrauensperson technischesProblemUnueberwindbar anstrengungenUnternommen aufschubUntunlich : Bool) : Option (Jgg Bool) :=
  if !gilt .bgbl20_2020 tag then none
  else some (Jgg.aus (jugendBeiHandlung tag alterBeiHandlung)
    (!verteidiger && !vertreterOderVertrauensperson && !(technischesProblemUnueberwindbar && anstrengungenUnternommen && aufschubUntunlich)))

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

/-- § 37a Abs 1: Körperliche Untersuchung zur Altersbestimmung: nur wenn andere Wege erheblich weniger Erfolg versprechen oder wesentlich aufwändiger sind, und nicht außer Verhältnis. Gilt für Beschuldigte. `none`: vor dem 1. Juni 2020.
    @key p37a/abs1/satz1, p37a/abs1/satz2 -/
def altersUntersuchung37a (tag : Datum) (andereWegeErheblichWenigerErfolgversprechend wesentlichAufwaendiger ausserVerhaeltnis : Wertung) : Option Wertung :=
  if !gilt .bgbl20_2020 tag then none
  else some (Wertung.und (Wertung.oder andereWegeErheblichWenigerErfolgversprechend wesentlichAufwaendiger) (Wertung.nicht ausserVerhaeltnis))

/-- § 37a Abs 2: Festgenommene oder in Untersuchungshaft genommene Jugendliche sind auf ihr Verlangen oder das des gesetzlichen Vertreters oder der Verteidigung unverzüglich ärztlich zu untersuchen. `none`: vor dem 1. Juni 2020.
    @key p37a/abs2 -/
def aerztlicheUntersuchung37a (alterBeiHandlung : Option Nat) (tag : Datum) (inHaft verlangenJugendlich verlangenVertreter verlangenVerteidiger : Bool) : Option (Jgg Bool) :=
  if !gilt .bgbl20_2020 tag then none
  else some (Jgg.aus (jugendBeiHandlung tag alterBeiHandlung) (inHaft && (verlangenJugendlich || verlangenVertreter || verlangenVerteidiger)))

/- @nicht-modelliert p37a/abs3/satz1: Verweis auf § 123 Abs 3 und 5 bis 7 StPO. -/
/- @nicht-modelliert p37a/abs3/satz2: Schriftliche Festhaltung der Ergebnisse. -/

/-! ## Beispiele -/

/-- **Satz (§ 39):** Beim Verbrechen ist ab der Information immer zu verteidigen; beim Vergehen ohne weitere Ermittlungen erst in Hauptverhandlung, Gegenüberstellung und Rechtsmittelverfahren; nach dem 18. Geburtstag bleibt eine Beigebung aufrecht. -/
theorem jggVerteidigung_verbrechen :
    notwendig39 (some 15) ⟨2024, 1, 1⟩ false true true false .sonst = some (.geregelt true) ∧
    notwendig39 (some 15) ⟨2024, 1, 1⟩ false true false false .sonst = some (.geregelt false) ∧
    notwendig39 (some 15) ⟨2024, 1, 1⟩ false false true false .sonst = some (.geregelt false) ∧
    notwendig39 (some 15) ⟨2024, 1, 1⟩ false false true true .sonst = some (.geregelt true) ∧
    notwendig39 (some 15) ⟨2024, 1, 1⟩ false false false false .hauptverhandlung = some (.geregelt true) ∧
    notwendig39 (some 19) ⟨2024, 1, 1⟩ true false false false .sonst = some (.geregelt true) ∧
    notwendig39 (some 19) ⟨2024, 1, 1⟩ false true true true .hauptverhandlung = some .nichtGeregelt ∧
    notwendig39 (some 15) ⟨2020, 5, 31⟩ false true true false .sonst = none ∧
    notwendig39 (some 15) ⟨2020, 6, 1⟩ false true true false .sonst = some (.geregelt true) := by
  decide

/-- **Beispiele (§§ 37, 36a):** -/
theorem jggVernehmung_beispiele :
    beiziehung37 15 (some 15) ⟨2024, 1, 1⟩ .sonstige false true = some (.geregelt .vertrauensperson) ∧
    beiziehung37 15 (some 15) ⟨2024, 1, 1⟩ .sonstige false false = some (.geregelt .bildUndTonAufzeichnung) ∧
    beiziehung37 15 (some 15) ⟨2024, 1, 1⟩ .festnahmeOderVorfuehrung false true = some (.geregelt .verteidiger) ∧
    beiziehung37 19 (some 19) ⟨2022, 12, 31⟩ .festnahmeOderVorfuehrung false true = some (.geregelt .verteidiger) ∧
    beiziehung37 19 (some 19) ⟨2023, 1, 1⟩ .festnahmeOderVorfuehrung false true = some .nichtGeregelt ∧
    beiziehung37 30 (some 30) ⟨2024, 1, 1⟩ .sonstige false true = some .nichtGeregelt ∧
    aufzeichnung36a (some 15) ⟨2024, 1, 1⟩ false false false false false = some (.geregelt true) ∧
    aufzeichnung36a (some 15) ⟨2024, 1, 1⟩ false true false false false = some (.geregelt false) ∧
    aufzeichnung36a (some 15) ⟨2024, 1, 1⟩ false false true true false = some (.geregelt true) := by
  decide

/-! ## Weitere Randfälle -/

/-- **Sätze (§ 39 Abs 1 bis 4):** -/
theorem jggNotwendig_tabelle :
    notwendig39 (some 15) ⟨2024, 1, 1⟩ false false false false .gegenueberstellung = some (.geregelt true) ∧
    notwendig39 (some 15) ⟨2024, 1, 1⟩ false false false false .rechtsmittelverfahrenNachAnmeldung = some (.geregelt true) ∧
    nichtigkeit39 (some 15) ⟨2024, 1, 1⟩ .hauptverhandlung false = some (.geregelt true) ∧
    nichtigkeit39 (some 15) ⟨2024, 1, 1⟩ .hauptverhandlung true = some (.geregelt false) ∧
    nichtigkeit39 (some 15) ⟨2024, 1, 1⟩ .sonst false = some (.geregelt false) ∧
    nichtigkeit39 (some 19) ⟨2024, 1, 1⟩ .hauptverhandlung false = some .nichtGeregelt ∧
    beigebung39 (some 15) ⟨2024, 1, 1⟩ true .ja .ja = some (.geregelt .keine) ∧
    beigebung39 (some 15) ⟨2024, 1, 1⟩ false .ja .nein = some (.geregelt .verfahrenshilfe) ∧
    beigebung39 (some 15) ⟨2024, 1, 1⟩ false .nein .ja = some (.geregelt .verfahrenshilfe) ∧
    beigebung39 (some 15) ⟨2024, 1, 1⟩ false .nein .nein = some (.geregelt .amtsverteidiger) ∧
    beigebung39 (some 15) ⟨2024, 1, 1⟩ false .offen .nein = some (.geregelt .offen) ∧
    beigebung39 (some 19) ⟨2024, 1, 1⟩ false .ja .nein = some .nichtGeregelt ∧
    bereitschaftsverteidiger39 (some 15) ⟨2024, 1, 1⟩ true false = some (.geregelt true) ∧
    bereitschaftsverteidiger39 (some 15) ⟨2024, 1, 1⟩ true true = some (.geregelt false) ∧
    bereitschaftsverteidiger39 (some 15) ⟨2024, 1, 1⟩ false false = some (.geregelt false) ∧
    bereitschaftsverteidiger39 (some 19) ⟨2024, 1, 1⟩ true false = some .nichtGeregelt ∧
    bereitschaftskostenTraegtJugendlicher39 (some 15) ⟨2024, 1, 1⟩ .ja .nein = some (.geregelt .nein) ∧
    bereitschaftskostenTraegtJugendlicher39 (some 15) ⟨2024, 1, 1⟩ .nein .ja = some (.geregelt .nein) ∧
    bereitschaftskostenTraegtJugendlicher39 (some 15) ⟨2024, 1, 1⟩ .nein .nein = some (.geregelt .ja) ∧
    ladungMitAufforderung39 true (.geregelt true) = .geregelt true ∧ ladungMitAufforderung39 true (.geregelt false) = .geregelt false ∧
    ladungMitAufforderung39 false (.geregelt true) = .geregelt false ∧ ladungMitAufforderung39 true .nichtGeregelt = .nichtGeregelt ∧
    berichtNach39 (.geregelt true) false = .geregelt true ∧ berichtNach39 (.geregelt true) true = .geregelt false ∧
    berichtNach39 (.geregelt false) false = .geregelt false := by
  decide

/-- **Sätze (§§ 36a, 37 Abs 2 und 3, 37a):** -/
theorem jggUntersuchung_tabelle :
    beiziehung37 15 (some 15) ⟨2024, 1, 1⟩ .sonstige true true = some (.geregelt .verteidigerVorhanden) ∧
    vertrauenspersonInBetracht37 15 (some 15) ⟨2024, 1, 1⟩ .lehrer .nein .nein .nein .nein = some (.geregelt .inBetracht) ∧
    vertrauenspersonInBetracht37 15 (some 15) ⟨2024, 1, 1⟩ .andere .nein .nein .nein .nein = some (.geregelt .offen) ∧
    vertrauenspersonInBetracht37 15 (some 15) ⟨2024, 1, 1⟩ .gesetzlicherVertreter .ja .nein .nein .nein = some (.geregelt .kannAusgeschlossenWerden) ∧
    vertrauenspersonInBetracht37 15 (some 15) ⟨2024, 1, 1⟩ .gesetzlicherVertreter .nein .ja .nein .nein = some (.geregelt .kannAusgeschlossenWerden) ∧
    vertrauenspersonInBetracht37 15 (some 15) ⟨2024, 1, 1⟩ .erzieher .nein .nein .offen .nein = some (.geregelt .offen) ∧
    vertrauenspersonInBetracht37 30 (some 30) ⟨2024, 1, 1⟩ .lehrer .nein .nein .nein .nein = some .nichtGeregelt ∧
    vertrauenspersonInBetracht37 15 (some 15) ⟨2015, 12, 31⟩ .lehrer .nein .nein .nein .nein = none ∧
    aufzeichnung36a (some 19) ⟨2024, 1, 1⟩ false false false false false = some .nichtGeregelt ∧
    aufzeichnung36a (some 15) ⟨2020, 5, 31⟩ false false false false false = none ∧
    aufzeichnung36a (some 15) ⟨2024, 1, 1⟩ true false false false false = some (.geregelt false) ∧
    aufzeichnung36a (some 15) ⟨2024, 1, 1⟩ false false true true true = some (.geregelt false) ∧
    aufzeichnung36a (some 15) ⟨2024, 1, 1⟩ false false true false true = some (.geregelt true) ∧
    altersUntersuchung37a ⟨2024, 1, 1⟩ .ja .nein .nein = some .ja ∧ altersUntersuchung37a ⟨2024, 1, 1⟩ .nein .ja .nein = some .ja ∧
    altersUntersuchung37a ⟨2024, 1, 1⟩ .nein .nein .nein = some .nein ∧ altersUntersuchung37a ⟨2024, 1, 1⟩ .ja .ja .ja = some .nein ∧
    altersUntersuchung37a ⟨2020, 5, 31⟩ .ja .ja .nein = none ∧
    aerztlicheUntersuchung37a (some 15) ⟨2024, 1, 1⟩ true true false false = some (.geregelt true) ∧
    aerztlicheUntersuchung37a (some 15) ⟨2024, 1, 1⟩ true false true false = some (.geregelt true) ∧
    aerztlicheUntersuchung37a (some 15) ⟨2024, 1, 1⟩ true false false true = some (.geregelt true) ∧
    aerztlicheUntersuchung37a (some 15) ⟨2024, 1, 1⟩ true false false false = some (.geregelt false) ∧
    aerztlicheUntersuchung37a (some 15) ⟨2024, 1, 1⟩ false true true true = some (.geregelt false) ∧
    aerztlicheUntersuchung37a (some 19) ⟨2024, 1, 1⟩ true true true true = some .nichtGeregelt := by
  decide

end AustrianLawLean.JGG.Verteidigung
