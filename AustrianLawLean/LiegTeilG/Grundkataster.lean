import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.LiegTeilG.Teilungsplan
import AustrianLawLean.LiegTeilG.Uebergangsrecht

/-!
# Liegenschaftsteilungsgesetz: Übereinstimmung mit dem Grundkataster, Rechtsmittel und Förmlichkeiten (§§ 26, 28, 31 bis 33)

Fassung: RIS, geltende Fassung am 22. Dezember 2026, CC BY 4.0. Liegenschaftsteilungsgesetz (Gesetzesnummer `10001787`): § 26 (`NOR40099965`), § 28 (`NOR40046947`), § 31 (`NOR12023837`),
§ 32 (`NOR40138416`), § 33 (`NOR12023839`).

Zitate:
* **§ 26 (nach dem Vermerk im RIS für das automationsunterstützte Grundbuch gegenstandslos, § 2 Abs 2 GUG):** „Soweit die Eintragungen im Gutsbestandsblatte des Grundbuches sich auf Tatsachen beziehen, die aus dem Grundkataster ersichtlich sind, hat das Gericht Veränderungen auf Grund des Anmeldungsbogens ohne Einvernehmung der Parteien von Amts wegen durchzuführen, wenn sich aus dem Grundbuchsstande keine Hindernisse ergeben.“
* **§ 28 Abs 1:** „Erlangt das Buchgericht durch eine Mitteilung der Vermessungsbehörde amtliche Kenntnis, daß die bücherliche Eintragung des Eigentums unterblieben ist, so hat es der säumigen Partei nach deren Einvernehmung eine Frist zu bestimmen, innerhalb welcher sie die Ordnung des Grundbuchsstandes zu bewirken oder sich über die Schritte auzuweisen hat, die sie zur Beseitigung entgegenstehender Hindernisse unternommen hat.“
* **§ 28 Abs 2:** „In gleicher Weise ist vorzugehen, wenn der Ersteher im Fall einer Zwangsversteigerung mit dem Antrag auf Einverleibung seines Eigentums und Löschung der nicht übernommenen Lasten und Rechte (§ 237 E. O.) säumig und das Exekutionsgericht zugleich Grundbuchsgericht ist; andernfalls hat das Exekutionsgericht das Grundbuchsgericht von der Säumigkeit des Erstehers zu verständigen, worauf dieses nach Absatz 1 vorzugehen hat.“
* **§ 28 Abs 3:** „Das Überschreiten der Frist, deren Einhaltung von Amts wegen zu überwachen ist, wird durch eine im vorhinein anzudrohende und im Falle der Wiederholung zu steigernde Geldstrafe bis 500 Euro geahndet.“
* **§ 28 Abs 4:** „Das Verfahren hat sich nach den Bestimmungen über das Verfahren in Angelegenheiten außer Streitsachen zu richten.“
* **§ 31:** „Gesuche um Grundteilungen, um Abschreibung und Zuschreibung zu einem demselben Eigentümer gehörigen Grundbuchskörper oder um Bildung eines selbständigen Grundbuchskörpers für denselben Eigentümer sowie um Aufforderung der Buchgläubiger gemäß § 4 bedürfen keiner Beglaubigung der Unterschrift des Antragstellers.“
* **§ 32 Satz 1:** „Die Anfechtung von Beschlüssen, die sich auf das Ansuchen einer Partei um Bewilligung einer grundbücherlichen Eintragung beziehen, einschließlich solcher Anträge, die vom Vermessungsamt beurkundet wurden, richtet sich nach den Bestimmungen der §§ 122 ff. GBG 1955. Für die Anfechtung sonstiger Beschlüsse über die in diesem Bundesgesetz geregelten Angelegenheiten gelten die Grundsätze des Verfahrens außer Streitsachen.“
* **§ 32 Satz 2:** „Wird einem Rekurs gegen einen Beschluss nach § 18 stattgegeben, so ist nach Rechtskraft des Beschlusses der frühere Grundbuchsstand nur hinsichtlich des Grundstücks wiederherzustellen, an dem die bücherlichen Rechte des Rekurswerbers bestehen.“
* **§ 33:** „Pläne und Planpausen, die von einer im § 1 bezeichneten Person oder Stelle beglaubigt sind, bedürfen für den gerichtlichen Gebrauch keiner weiteren Beglaubigung.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 22. Dezember 2026 (RIS Justiz: `"LiegTeilG §26"` 4 Treffer, `§28` 9, `§31` null, `§32` 22, `§33` null; VfGH zu § 28: V12/87).

* **OGH RS0117697** (`ECLI:AT:OGH0002:2003:RS0117697`, 5Ob299/02k): »Wird mit dem Anmeldungsbogen der Vermessungsbehörde in Wahrheit eine auf eine Eigentümsübertragung hinauslaufende Änderung des Grundbuchs angestrebt, stehen der Veränderung des Grundbuchstandes Hindernisse im Sinn des § 26 LiegTeilG entgegen.«
* **OGH RS0066369** (`ECLI:AT:OGH0002:1993:RS0066369`, 5Ob65/93): »Die Bestimmung des § 26 LiegTeilG gilt auch für einen vom Vermessungsamt auf Grund des § 52 Z 3 VermG erstellten Anmeldungsbogen, weil durch § 26 LiegTeilG die Übereinstimmung des Grundbuches und der Grundbuchsmappe mit dem Grundkataster schlechthin sichergestellt werden soll.«
* **OGH RS0060879** (`ECLI:AT:OGH0002:1971:RS0060879`, 5Ob18/71): »Keine Bedenken gegen die Verfassungsmöglichkeit der §§ 26, 27 LiegTeilG sowie der §§ 155 ff GV.«
* **OGH RS0108661** (`ECLI:AT:OGH0002:1997:RS0108661`, 5Ob366/97b): »Das in § 28 LiegTeilG vorgesehene Verfahren zur Herstellung der Grundbuchsordnung ist bei Vorliegen der gesetzlichen Voraussetzungen von Amts wegen einzuleiten und durchzuführen. Ein Antragsrecht und damit eine Beteiligtenstellung von Personen, die ein Interesse daran haben, daß das Grundbuch die Rechtslage richtig und vollständig wiedergibt, sieht diese Gesetzesbestimmung nicht vor. Die Fälle eines subjektiven Rechts auf Berichtigung des Grundbuchs sind allein in § 136 GBG erfaßt.«
* **OGH RS0066376** (`ECLI:AT:OGH0002:1938:RS0066376`, 3Ob112/38): »Das Verfahren zur Herstellung der Grundbuchsordnung im Sinne des § 28 Abs 1 LiegTeilG ist auch dann einzuleiten, wenn das Grundbuchsgericht aus Anlaß einer Exekution amtlich davon Kenntnis erlangt, daß die bücherliche Eintragung des Liegenschaftseigentümers unterblieben ist.«
* **OGH RS0066378** (`ECLI:AT:OGH0002:1984:RS0066378`, 5Ob29/84): »Als säumige Partei ist der Erwerber anzusehen, dessen Eigentumsrecht an der Liegenschaft oder an ihren Teilen (Teilflächen, Trennstücke) nicht einverleibt wurde.«
* **OGH RS0059575** (`ECLI:AT:OGH0002:1984:RS0059575`, 5Ob77/84): »§ 461 Abs 2 Geo und der darin ausgedrückte allgemeine Grundsatz, daß der Aufwand an Zeit, Arbeit und Kosten nicht in einem mit der Bedeutung des Erfolgs nach den Maßstäben wirtschaftlicher Zumutbarkeit und rechtsstaatlicher Notwendigkeit unvertretbaren Mißverhältnis stehen soll, darf nur dann berücksichtigt werden, wenn er in den Grenzen der gesetzlichen Deckung ausgelegt wurde. Ein Grundstück von eintausendsiebenhundert Quadratmeter und keinen besonderen Vermessungsschwierigkeiten hält sich nicht im Rahmen der Ausnahme.«
* **OGH RS0007021** (`ECLI:AT:OGH0002:1955:RS0007021`, 1Ob94/55): »Nur die Anfechtung von Beschlüssen, die sich auf das Ansuchen einer Partei um Bewilligung einer bücherlichen Eintragung beziehen, unterliegt der dreissigtägigen Rekursfrist, während für die Anfechtung sonstiger Beschlüsse über die im LiegTeilG geregelten Angelegenheiten die Grundsätze des Verfahrens außer Streitsachen, also auch die 14 tägigen Rekursfrist, gelten.«
* **OGH RS0007338** (`ECLI:AT:OGH0002:1957:RS0007338`, 2Ob633/55): »Keine Anwendbarkeit des § 11 Abs 2 AußStrG im Liegenschaftsteilungsverfahren.«
* **OGH RS0110528** (`ECLI:AT:OGH0002:1998:RS0110528`, 5Ob57/98p): »Mit dem Rekurs gemäß § 32 LiegTeilG kann der Liegenschaftseigentümer geltend machen, daß der Anmeldungsbogen nicht den Urkunden, auf die er sich beruft und die ihm angeschlossen sind, entspricht.«

Der VfGH hat in V12/87 (2. März 1988, `ECLI:AT:VFGH:1988:V12.1987`) ausgesprochen, § 28 Abs 1 lasse keine Ausnahme wegen unverhältnismäßiger Schwierigkeit oder Kosten zu, und § 461 Abs 2 Geo (teilweise) aufgehoben. Die übrigen Treffer
(Parteistellung, außerordentlicher Revisionsrekurs, Verfahrensrechtliches, Fristen der Landesgerichte) sind nicht modelliert.

## Spannungen

Keine.

## Befunde

* **Eine Eigentumsübertragung sperrt die amtswegige Durchführung (`eigentumsaenderung_nie_amtswegig`):** OGH RS0117697.
* **Ohne vorherige Androhung keine Geldstrafe, und die Höchststrafe folgt dem Tag des Verhaltens (`strafe_nur_angedroht`).**
* **Die Vermessungsamt-beurkundeten Anträge wechseln 2012 das Rechtsmittelregime (`rechtsmittel_an_den_grenzen`).**
* **Wer nur interessiert ist, kann das Verfahren nicht beantragen (`antragsrecht28_faelle`):** OGH RS0108661.

## Annahmen

* Die Frist nach § 28 Abs 3 ist eine gerichtlich bestimmte Frist. § 28 Abs 4 verweist auf das Außerstreitverfahren, dort gelten nach § 23 Abs 1 AußStrG (`NOR40124990`) die Fristregeln der ZPO, also § 126 Abs 2 ZPO (`NOR40138482`: Samstag, Sonntag, Feiertag und Karfreitag verschieben das Ende).
  Daneben gilt Art 5 EuFrÜb auch für Fristen, die ein Gericht festsetzt (Art 1 Abs 1 lit a, `NOR12010622`). `fristUeberschritten` sagt nur dann etwas, wenn beide Regeln gleich ausgehen; sonst, etwa am Karfreitag, ‚offen‘.
* Vor dem 1. 1. 2012 (Fassung des § 126 ZPO im RIS davor ohne Samstag und Karfreitag, Samstagsgesetz nicht gelesen) ist die Frage offen.
* Die Höchststrafe richtet sich nach dem Tag des Verhaltens (Art 32 Z 16; für die Euro-Umstellung dieselbe Regel angenommen).

## Nicht modelliert

* Die Einvernehmung der säumigen Partei und die Verständigung zwischen Exekutions- und Grundbuchsgericht.
* Die Rekursfrist (§ 32 Satz 1 Außerstreit; OGH RS0007021 zur alten Fassung) und die Zulässigkeit des Revisionsrekurses.
* Die Übermittlung der Anzeige durch die Vermessungsbehörde.

**Mutation (23. 12. 2026), geänderte Definitionen `fristUeberschritten`, `fristSetzen`:** 12 Mutanten, 9 gültig, 9 getötet, 3 ungültig.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 26, 28, 31 bis 33 LiegTeilG, OGH RS0117697, RS0108661, RS0059575, VfGH V12/87 | `eigentumsaenderung_nie_amtswegig`, `strafe_nur_angedroht`, `rechtsmittel_an_den_grenzen`, `antragsrecht28_faelle`

namespace AustrianLawLean.LiegTeilG.Grundkataster

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.LiegTeilG
open AustrianLawLean.Grundlagen.Fristende (Regel argKalender)

/-! ## § 26: Veränderungen auf Grund des Anmeldungsbogens -/

/-- § 26 mit OGH RS0117697: Führt das Gericht die Veränderung von Amts wegen ohne Einvernehmung der Parteien durch? Bei Tatsachen aus dem Kataster ohne Hindernis ja; eine auf Eigentumsübertragung hinauslaufende Änderung ist ein Hindernis;
    zu anderen Eintragungen sagt § 26 nichts.
    @key 10001787/p26/t1 -/
def amtswegigDurchfuehren (tatsacheAusKataster eigentumsuebertragung : Bool) (hindernis : Wertung) : Wertung :=
  if !tatsacheAusKataster then .offen
  else if eigentumsuebertragung then .nein
  else Wertung.nicht hindernis

/-- **Satz (OGH RS0117697):** Eine Eigentumsübertragung wird nie amtswegig nach § 26 durchgeführt. -/
theorem eigentumsaenderung_nie_amtswegig (h : Wertung) : amtswegigDurchfuehren true true h = .nein := rfl

/-- Die Fälle des § 26. -/
theorem amtswegig_faelle :
    amtswegigDurchfuehren true false .nein = .ja ∧ amtswegigDurchfuehren true false .ja = .nein ∧ amtswegigDurchfuehren true false .offen = .offen ∧
    amtswegigDurchfuehren false false .nein = .offen := by decide

/-! ## § 28: Herstellung der Grundbuchsordnung -/

/-- Woher das Gericht von der unterbliebenen Eintragung des Eigentums weiß. -/
inductive Kenntnisquelle where
  | vermessungsbehoerde
  | exekution
  /-- `erstmalsAnhaengig`: wann die Abhandlung erstmals anhängig gemacht wurde; sonst `moeglichAb`, seit wann sie anhängig gemacht werden konnte. -/
  | verlassenschaft (erstmalsAnhaengig : Option Datum) (moeglichAb : Datum)
  | sonstige
  deriving DecidableEq, Repr

/-- § 28 Abs 1 mit OGH RS0066376: Ist die Frist zu bestimmen? Bei Kenntnis aus Mitteilung der Vermessungsbehörde oder aus einer Exekution ja; bei Verlassenschaft nach alter Fassung (Abhandlung vor 2005, Art 32 § 8) ja; sonst offen.
    @key 10001787/p28/abs1
    @key 10001787/p28/abs2 -/
def fristSetzen : Kenntnisquelle → Wertung
  | .vermessungsbehoerde | .exekution => .ja
  | .verlassenschaft erstmals moeglich => if Uebergangsrecht.neuesAbhandlungsrecht erstmals moeglich then .offen else .ja
  | .sonstige => .offen

/-- Die Kenntnisquellen. -/
theorem kenntnisquellen :
    fristSetzen .vermessungsbehoerde = .ja ∧ fristSetzen .exekution = .ja ∧ fristSetzen (.verlassenschaft (some ⟨2004, 12, 31⟩) ⟨2000, 1, 1⟩) = .ja ∧
    fristSetzen (.verlassenschaft (some ⟨2005, 1, 1⟩) ⟨2000, 1, 1⟩) = .offen ∧ fristSetzen (.verlassenschaft none ⟨2004, 12, 31⟩) = .ja ∧
    fristSetzen (.verlassenschaft none ⟨2005, 1, 1⟩) = .offen ∧ fristSetzen .sonstige = .offen := by decide

/-- Mit welchem Interesse sich jemand beteiligen will. -/
inductive Interesse28 where
  | blossesInteresseAnRichtigemGrundbuch
  | berichtigungsanspruch136
  deriving DecidableEq, Repr

/-- OGH RS0108661: Gibt es im Verfahren nach § 28 ein Antragsrecht? Wer nur an einem richtigen Grundbuch interessiert ist, nicht; die Berichtigung steht in § 136 GBG (dort zu prüfen). -/
def antragsrecht28 : Interesse28 → Wertung
  | .blossesInteresseAnRichtigemGrundbuch => .nein
  | .berichtigungsanspruch136 => .offen

/-- Das bloße Interesse gibt kein Antragsrecht. -/
theorem antragsrecht28_faelle :
    antragsrecht28 .blossesInteresseAnRichtigemGrundbuch = .nein ∧ antragsrecht28 .berichtigungsanspruch136 = .offen := by decide

/-- § 28 Abs 3 und 4: Ist die Frist überschritten? `letzter`: der letzte Tag der bestimmten Frist, `erfuellt`: der Tag der Erfüllung. Gerechnet nach § 126 Abs 2 ZPO (über § 23 AußStrG) und nach Art 5 EuFrÜb; gehen beide gleich
    aus, steht die Antwort fest, sonst ‚offen‘. `karfreitag`: ob der Karfreitag nach Art 5 noch als freier Tag gilt. Vor dem 1. 1. 2012 offen.
    @key 10001787/p28/abs3 -/
def fristUeberschritten (karfreitag : Wertung) (letzter erfuellt : Datum) : Wertung :=
  if !Uebergangsrecht.neuesRecht .jaenner2012 letzter then .offen
  else
    let zpo := (Regel.zpo126.ende (argKalender karfreitag) (Datum.toTag letzter)).rechtzeitig (Datum.toTag erfuellt)
    let art5 := (Regel.zivilrecht.ende (argKalender karfreitag) (Datum.toTag letzter)).rechtzeitig (Datum.toTag erfuellt)
    if zpo = art5 then Wertung.nicht zpo else .offen

/-- § 28 Abs 3: Darf diese Geldstrafe verhängt werden? Nur bei Überschreitung, nach vorheriger Androhung, bis zur Höchststrafe, die am Tag des Verhaltens galt; `none`: Höchststrafe für den Tag unbekannt oder andere Währung.
    @key 10001787/p28/abs3 -/
def strafeZulaessig (verhalten : Datum) (betrag : Uebergangsrecht.Betrag) (angedroht : Bool) (ueberschritten : Wertung) : Option Wertung :=
  match Uebergangsrecht.grenze28 verhalten with
  | none => none
  | some g =>
    if betrag.waehrung != g.waehrung then none
    else some (Wertung.und (Wertung.ofBool (angedroht && decide (betrag.wert ≤ g.wert))) ueberschritten)

/-- § 28 Abs 3: Wird bei Wiederholung gesteigert? Nur eine höhere Strafe steigert. Ohne Vorstrafe offen. -/
def steigerungErfuellt (vorige : Option Nat) (neu : Nat) : Wertung :=
  match vorige with
  | none => .offen
  | some v => Wertung.ofBool (decide (v < neu))

/-- **Satz:** Ohne Androhung oder ohne Überschreitung keine Strafe; die Höchststrafe 500 Euro gilt an der Grenze, 1997 noch 5 000 Schilling. -/
theorem strafe_nur_angedroht :
    strafeZulaessig ⟨2026, 1, 1⟩ ⟨500, .euro⟩ true .ja = some .ja ∧ strafeZulaessig ⟨2026, 1, 1⟩ ⟨501, .euro⟩ true .ja = some .nein ∧
    strafeZulaessig ⟨2026, 1, 1⟩ ⟨100, .euro⟩ false .ja = some .nein ∧ strafeZulaessig ⟨2026, 1, 1⟩ ⟨100, .euro⟩ true .nein = some .nein ∧
    strafeZulaessig ⟨1997, 6, 1⟩ ⟨5000, .schilling⟩ true .ja = some .ja ∧ strafeZulaessig ⟨1997, 6, 1⟩ ⟨5001, .schilling⟩ true .ja = some .nein ∧
    strafeZulaessig ⟨1998, 1, 1⟩ ⟨6500, .schilling⟩ true .ja = some .ja ∧ strafeZulaessig ⟨2002, 1, 1⟩ ⟨100, .schilling⟩ true .ja = none ∧
    strafeZulaessig ⟨1985, 1, 1⟩ ⟨100, .schilling⟩ true .ja = none ∧ steigerungErfuellt (some 100) 101 = .ja ∧
    steigerungErfuellt (some 100) 100 = .nein ∧ steigerungErfuellt none 100 = .offen := by decide

/-- Die Frist am freien Tag: Ende an einem Samstag, erfüllt am Montag ist nicht überschritten; endet sie am Karfreitag (3. 4. 2026) und wird am Dienstag nach Ostern erfüllt, ist es nur sicher, wenn der Karfreitag auch nach Art 5 frei ist. -/
theorem frist28_wochenende :
    fristUeberschritten .offen ⟨2026, 3, 14⟩ ⟨2026, 3, 16⟩ = .nein ∧ fristUeberschritten .offen ⟨2026, 3, 14⟩ ⟨2026, 3, 17⟩ = .ja ∧
    fristUeberschritten .offen ⟨2026, 3, 13⟩ ⟨2026, 3, 13⟩ = .nein ∧
    fristUeberschritten .ja ⟨2026, 4, 3⟩ ⟨2026, 4, 7⟩ = .nein ∧ fristUeberschritten .offen ⟨2026, 4, 3⟩ ⟨2026, 4, 7⟩ = .offen ∧
    fristUeberschritten .nein ⟨2026, 4, 3⟩ ⟨2026, 4, 7⟩ = .offen ∧ fristUeberschritten .offen ⟨2012, 1, 2⟩ ⟨2012, 1, 2⟩ = .nein ∧
    fristUeberschritten .offen ⟨2011, 12, 30⟩ ⟨2011, 12, 30⟩ = .offen := by decide +kernel

/-! ## § 32 und § 28 Abs 4: Rechtsmittelregime -/

/-- Die Art des angefochtenen Beschlusses. -/
inductive Beschlussart where
  | ansuchenEinerPartei
  | vomVermessungsamtBeurkundet
  | paragraf28
  | sonstiger
  deriving DecidableEq, Repr

/-- Nach welchen Regeln angefochten wird. -/
inductive Rechtsmittelregime where
  | gbg122
  | ausserstreit
  deriving DecidableEq, Repr

/-- § 32 Satz 1 und § 28 Abs 4: Welches Regime? Ansuchen einer Partei: §§ 122 ff GBG; vom Vermessungsamt beurkundete Anträge seit 1. 5. 2012 ebenso, 2009 bis 2012 Außerstreit; Beschlüsse nach § 28 und sonstige Außerstreit.
    `none` vor 2009 für die beurkundeten.
    @key 10001787/p32/t1/satz1
    @key 10001787/p28/abs4 -/
def rechtsmittelRegime (tag : Datum) : Beschlussart → Option Rechtsmittelregime
  | .ansuchenEinerPartei => some .gbg122
  | .vomVermessungsamtBeurkundet =>
    match Uebergangsrecht.fassungGilt .p32 tag with
    | .vorher => none
    | .novelle2008 => some .ausserstreit
    | _ => some .gbg122
  | .paragraf28 | .sonstiger => some .ausserstreit

/-- Die Grenztage 2009 und 2012. -/
theorem rechtsmittel_an_den_grenzen :
    rechtsmittelRegime ⟨2012, 5, 1⟩ .vomVermessungsamtBeurkundet = some .gbg122 ∧ rechtsmittelRegime ⟨2012, 4, 30⟩ .vomVermessungsamtBeurkundet = some .ausserstreit ∧
    rechtsmittelRegime ⟨2008, 12, 31⟩ .vomVermessungsamtBeurkundet = none ∧ rechtsmittelRegime ⟨2026, 1, 1⟩ .ansuchenEinerPartei = some .gbg122 ∧
    rechtsmittelRegime ⟨2026, 1, 1⟩ .paragraf28 = some .ausserstreit ∧ rechtsmittelRegime ⟨2026, 1, 1⟩ .sonstiger = some .ausserstreit := by decide

/-! ## §§ 31 und 33: Förmlichkeiten -/

/-- Die Art eines Gesuchs. -/
inductive Gesuchsart where
  | grundteilung
  | abUndZuschreibungSelberEigentuemer
  | neuerKoerperSelberEigentuemer
  | aufforderungNachParagraf4
  | sonstiges
  deriving DecidableEq, Repr

/-- § 31: Braucht die Unterschrift des Antragstellers eine Beglaubigung? Für die aufgezählten Gesuche nicht; zu anderen sagt § 31 nichts.
    @key 10001787/p31/t1 -/
def beglaubigungNoetig : Gesuchsart → Wertung
  | .sonstiges => .offen
  | _ => .nein

/-- § 33: Braucht ein beglaubigter Plan eine weitere Beglaubigung für den gerichtlichen Gebrauch? Nein, wenn ihn eine Person oder Stelle nach § 1 beglaubigt hat; sonst sagt § 33 nichts.
    @key 10001787/p33/t1 -/
def weitereBeglaubigungNoetig (beglaubigtVon : Teilungsplan.Verfasser) (beglaubigt : Bool) : Wertung :=
  if beglaubigt && Teilungsplan.geeignet beglaubigtVon then .nein else .offen

/-- Die Förmlichkeiten. -/
theorem foermlichkeiten :
    beglaubigungNoetig .grundteilung = .nein ∧ beglaubigungNoetig .abUndZuschreibungSelberEigentuemer = .nein ∧
    beglaubigungNoetig .neuerKoerperSelberEigentuemer = .nein ∧ beglaubigungNoetig .aufforderungNachParagraf4 = .nein ∧
    beglaubigungNoetig .sonstiges = .offen ∧ weitereBeglaubigungNoetig .ingenieurkonsulent true = .nein ∧
    weitereBeglaubigungNoetig .ingenieurkonsulent false = .offen ∧ weitereBeglaubigungNoetig .sonstige true = .offen := by decide

end AustrianLawLean.LiegTeilG.Grundkataster
