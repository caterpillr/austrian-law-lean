import AustrianLawLean.ASVG.Richtsatz293
import AustrianLawLean.ASVG.Sozialhilfeersatz324
import AustrianLawLean.ASVG.ErsatzVersicherungstraeger315
import AustrianLawLean.Grundlagen.Kuendigungstermin

/-!
# Beamten-Kranken- und Unfallversicherung: Träger untereinander und Sozialhilfe (§§ 118 bis 124 B-KUVG)

Fassung: Gesetzesnummer `10008215`. RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Beamten-Kranken- und Unfallversicherungsgesetz (B-KUVG), BGBl. Nr. 200/1967:
§ 118 (`NOR12095604`), § 118a (`NOR40178557`), § 118b (`NOR40146687`), § 119 (`NOR40211597`), § 119a (`NOR40146688`), § 120 (`NOR12095607`),
§ 121 (`NOR40256500`), § 122 (`NOR12095609`), § 123 (`NOR12095610`), § 124 (`NOR12095611`).

Wenn eine Stelle für die Versicherungsanstalt in Vorlage geht, gleichen die Träger untereinander aus. Wenn die Sozialhilfe eine versicherte Person
unterstützt, holt sie sich das Geld aus deren Versicherungsleistung zurück, begrenzt und unter Fristen. Personenkreis: nach dem B-KUVG Versicherte und Anspruchsberechtigte,
Träger der Sozialversicherung und der Sozialhilfe. Gleiche Regeln des ASVG sind importiert (`ASVG.Sozialhilfeersatz324`, `ASVG.ErsatzVersicherungstraeger315`).

Zitate:
* **§ 118 Abs 3:** „höchstens mit dem Betrag zu ersetzen, den er aufzuwenden gehabt hätte, wenn er die entsprechende Leistung erbracht hätte.“
* **§ 118 Abs 4:** „bei sonstigem Verlust des Anspruches binnen sechs Jahren von dem Tag an geltend zu machen“
* **§ 118b Abs 2:** „einen pauschalen Krankenversicherungsbeitrag in der Höhe von 7,65 % der Aufwendungen für das Rehabilitationsgeld zu entrichten.“
* **§ 121 Abs 3 Satz 1:** „höchstens jedoch bis zu 80 vH der Rente auf den Träger der Sozialhilfe über“
* **§ 121 Abs 3 Satz 2:** „so sind ihm 50 v. H. der Rente für den ersten und je 10 v. H. für jeden weiteren unterhaltsberechtigten Angehörigen zu belassen.“
* **§ 122 Abs 2 Z 1:** „Kosten der Bestattung aus dem Teilersatz der Bestattungskosten“
* **§ 123 Satz 1:** „jedoch darf der Abzug bei wiederkehrenden Geldleistungen jeweils den halben Betrag der einzelnen fälligen Geldleistungen nicht übersteigen.“
* **§ 124 Abs 1:** „wenn er nicht spätestens sechs Monate nach Ablauf der Leistung der Sozialhilfe bei der Versicherungsanstalt geltend gemacht wird.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 1. Jänner 2027 mit `ris.py judikatur "B-KUVG §118"`, `"§121"` und `"§123"` beim OGH und beim VwGH (nur Rechtssätze): je 0 Treffer. §§ 118a, 118b, 119, 119a, 120, 122, 124 nicht abgefragt.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz**
* Anders als § 324 Abs 1 Satz 2 ASVG hat § 121 keinen Satz über die Unterstützung von Angehörigen; für sie antwortet das Modell offen.
* Anders als § 330 Abs 3 ASVG schließt § 124 den Ersatz nicht aus, wenn die Geldleistung schon fällig war, bevor die Sozialhilfe von ihrem Anfall benachrichtigt wurde.
* § 121 Abs 3 nennt keine Jugendwohlfahrt; für ihren Kostenträger gibt es hier keinen Übergang.

## Annahmen

1. Die Angehörigenzahl des § 121 Abs 3 ist die Zahl der gesetzlich Unterhaltsberechtigten; je Angehörigem zählen der verbleibende Teil der Rente und das sonstige Nettoeinkommen.
2. § 122 Abs 2: Fällt die Leistung der Sozialhilfe unter keine der drei Ziffern, gibt es nach § 122 keinen Ersatz.
3. § 118b Abs 1 Satz 3: Das „Ende des Folgemonats nach entsprechender Rechnungslegung“ meint den letzten Tag des Kalendermonats nach dem Monat der Rechnung; er wird nicht über Wochenende und Feiertag verschoben.

## Nicht modelliert

@nicht-modelliert p118a/t1: Verweis auf den Belastungsausgleich nach § 322a ASVG zwischen den Krankenversicherungsträgern; § 322a ASVG ist nicht modelliert, für Versicherte folgt daraus weder Recht noch Pflicht
@nicht-modelliert p118b/abs1/satz2: Pflicht zur Führung einer eigenen Kostenstelle, Buchhaltung ohne Folge im Einzelfall
@nicht-modelliert p119a/t1: Gemeinsamer Verein für die Ausbildung von Gutachterinnen und Gutachtern; Organisationsauftrag ohne Rechtsfolge für Versicherte

## Mutationsprüfung

`tools/mutiere.py`: 54 von 61 gültigen Mutanten getötet. Gleichwertig sind die 7 übrigen: der Tag 1 in `rehaErsatzFaelligBis` (jeder Tag desselben Monats
ergibt denselben Monatsletzten), die Vertauschung in `hilfePflicht` und `ersatzDemGrunde` (symmetrisch, deshalb ohne Killer), die Verneinung in `ersatz121`
(Geld- und Sachleistungsersatz sind beide das Minimum), die Platzhalterzahl bei leerer Angehörigenliste in `uebergang121` (ohne Angehörige geht der
Richtsatz nicht ein) und die Verneinung in `abzug123` (die Zustimmung geht nicht ein).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 118 bis 124 B-KUVG (Ersatz zwischen Trägern, Rehabilitationsgeld, Verwaltungshilfe, Ersatz an die Sozialhilfe) | `bkuvg_ersatz_traeger_gedeckelt`, `bkuvg_rente_im_heim_mindestens_ein_fuenftel`, `bkuvg_abzug_halbe_leistung`

namespace AustrianLawLean.BKUVG.TraegerSozialhilfe

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.ASVG.Sozialhilfeersatz324
open AustrianLawLean.ASVG.ErsatzVersicherungstraeger315
open AustrianLawLean.ASVG (Richtsatz293.grundrichtsatz)

/-! ## Ersatz zwischen den Versicherungsträgern (§ 118) -/

/-- § 118 Abs 1 bis 3: Was ersetzt der zuständige Träger (Cent)? `andererZustaendig`: Die Leistung hat ein Träger erbracht, der nicht zuständig
    war (Versicherungsanstalt oder ein anderer, jeweils nach seiner Rolle). Ersetzt wird der Aufwand, höchstens das, was der zuständige Träger
    selbst aufgewendet hätte. War der leistende Träger zuständig, regelt § 118 nichts (`none`).
    @key p118/abs1
    @key p118/abs2
    @key p118/abs3 -/
def ersatz118 (andererZustaendig : Bool) (aufwand eigenerAufwand : Nat) : Option Nat :=
  if andererZustaendig then some (min aufwand eigenerAufwand) else none

/-- § 118 Abs 4: Der Anspruch verfällt ohne Geltendmachung binnen sechs Jahren ab der letzten Leistung, auf die er sich gründet.
    @key p118/abs4 -/
def rechtzeitig118 (letzteLeistung geltend : Datum) : Option Wertung := rechtzeitig320b false letzteLeistung geltend

/-! ## Rehabilitationsgeld (§ 118b) -/

/-- § 118b Abs 1 Satz 1 und Abs 2: Was hat die Pensionsversicherungsanstalt der Versicherungsanstalt für eine nach dem B-KUVG krankenversicherte
    Person mit Rehabilitationsgeld zu zahlen (Cent, mit Bruchteilen)? Das Rehabilitationsgeld selbst, die anteiligen Verwaltungskosten und den
    Krankenversicherungsbeitrag von 7,65 % der Aufwendungen für das Rehabilitationsgeld. Sonst regelt § 118b nichts (`none`).
    @key p118b/abs1/satz1
    @key p118b/abs2 -/
def rehaErsatz (krankenversichertBkuvg beziehtRehageld : Bool) (rehageld verwaltungskosten : Nat) : Option (Nat × Nat × Rat) :=
  if krankenversichertBkuvg && beziehtRehageld then some (rehageld, verwaltungskosten, (765 : Rat) * rehageld / 10000) else none

/-- § 118b Abs 1 Satz 3: Der Ersatz ist quartalsmäßig bis zum Ende des Monats nach dem Monat der Rechnungslegung zu leisten.
    @key p118b/abs1/satz3 -/
def rehaErsatzFaelligBis (rechnung : Datum) : Datum :=
  Grundlagen.Kuendigungstermin.monatsende ((⟨rechnung.jahr, rechnung.monat, 1⟩ : Datum).plusMonate 1)

/-! ## Gegenseitige Verwaltungshilfe (§ 119) -/

/-- § 119 Satz 1: Die Versicherungsanstalt und die anderen Träger samt Dachverband haben Ersuchen zur Aufgabenerfüllung im Rahmen ihrer
    Zuständigkeit zu entsprechen. Außerhalb sagt der Satz nichts (offen).
    @key p119/t1/satz1 -/
def hilfePflicht (zurAufgabenerfuellung inZustaendigkeit : Bool) : Wertung := ersuchenZuEntsprechen zurAufgabenerfuellung inZustaendigkeit

/-- § 119 Satz 1 (Anträge und Meldungen fristwahrend weiterleiten): Bei einem anderen Versicherungsträger eingelangt zählt der dortige Eingang.
    Bei einer Stelle, die kein Versicherungsträger ist, regelt der Satz nichts (offen). -/
def antragFristwahrend (beiVersicherungstraeger : Bool) (eingang fristende : Datum) : Wertung :=
  fristGewahrt beiVersicherungstraeger eingang fristende

/-- § 119 Satz 2: Die Hilfe umfasst die automationsunterstützte Datenübermittlung für Melde- und Beitragsverfahren, Leistungen und
    Ersatzansprüche.
    @key p119/t1/satz2 -/
def datenumfasst119 (z : Zweck) : Wertung := datenuebermittlungUmfasst z

/-! ## Die Sozialhilfe (§§ 120 bis 122) -/

/-- § 120: Berühren die Regeln des B-KUVG die gesetzlichen Pflichten der Träger der Sozialhilfe zur Unterstützung? Nein.
    @key p120/t1 -/
def sozialhilfePflichtBeruehrt : Wertung := nein

/-- § 121 Abs 1 und 2: Wie viel ersetzt die Versicherungsanstalt (Cent)? `anspruch`: Anspruch auf die Versicherungsleistung nach dem B-KUVG für
    die Zeit der Unterstützung; `leistung`: ihre Höhe (bei Sachleistungen die Kosten, die der Anstalt selbst entstünden). Geld nur während des
    Feststellungsverfahrens oder bei nachgewiesen verspäteter Auszahlung; Sachleistungen ohne diese Schranke. Wird eine Angehörige oder ein
    Angehöriger unterstützt (`angehoeriger`), ist offen (`none`), weil § 121 dazu nichts sagt. Ohne Anspruch nichts.
    @key p121/abs1
    @key p121/abs2 -/
def ersatz121 (angehoeriger anspruch geldleistung waehrendVerfahren verspaeteteAuszahlungNachgewiesen : Bool) (geleistet leistung : Nat) :
    Option Nat :=
  if angehoeriger then none
  else if !anspruch then some 0
  else if !ersatzNichtGesperrt324Abs2 geldleistung waehrendVerfahren verspaeteteAuszahlungNachgewiesen then some 0
  else if geldleistung then some (ersatzGeld geleistet leistung)
  else ersatzSachleistung geleistet leistung false

/-- § 121 Abs 3 Sätze 1 bis 3: der auf den Träger der Sozialhilfe (oder das Land bei Behindertenhilfe) übergehende Teil der Rente (Cent).
    `rentenberechtigt` und `untergebracht`: Rentenberechtigte Person, auf Kosten des Sozialhilfeträgers oder Landes in einer der genannten
    Einrichtungen oder auf einer Pflegestelle verpflegt. `angehoerige`: je Unterhaltsberechtigtem (verbleibender Teil der Rente, sonstiges
    Nettoeinkommen). `none`: Richtsatz des Jahres nicht bekannt, obwohl Angehörige da sind. Sonst kein Übergang.
    @key p121/abs3/satz1
    @key p121/abs3/satz2
    @key p121/abs3/satz3 -/
def uebergang121 (rentenberechtigt untergebracht : Bool) (jahr rente verpflegskosten : Nat) (angehoerige : List (Nat × Nat)) : Option Nat :=
  if !(rentenberechtigt && untergebracht) then some 0
  else if angehoerige.isEmpty then some (uebergang324 .grenze rente verpflegskosten [] 0)
  else (Richtsatz293.grundrichtsatz jahr (.eigene false)).map (fun r => uebergang324 .grenze rente verpflegskosten angehoerige r)

/-- § 121 Abs 3 Satz 4: Die für Angehörige belassenen Beträge können unmittelbar an sie gezahlt werden (kein Anspruch darauf).
    @key p121/abs3/satz4 -/
def direktAnAngehoerige (belassen : Nat) : Wertung := direktAnAngehoerigeMoeglich belassen

/-- § 121 Abs 4 Satz 1: Gilt Abs 3 sinngemäß für den Bund? Bei Unterbringung nach § 21 Abs 1 StGB oder § 179a StVG auf Kosten des Bundes in
    einem forensisch-therapeutischen Zentrum oder einer Einrichtung. Dann steht der Betrag dem Bund zu. Anders als § 324 Abs 4 ASVG nennt § 121
    keine Bezieherinnen und Bezieher von Rehabilitationsgeld.
    @key p121/abs4/satz1 -/
def bundAnstelleSozialhilfe (forensischAufKostenDesBundes rentenberechtigt : Bool) : Bool := forensischAufKostenDesBundes && rentenberechtigt

/-- § 121 Abs 4 Satz 2: Die Versicherungsanstalt kann den Betrag unmittelbar an das Zentrum oder die Einrichtung zahlen (Ermessen).
    @key p121/abs4/satz2 -/
def direktAnEinrichtung (forensisch : Bool) : Wertung := if forensisch then offen else nein

/-- § 122 Abs 1: Gebührt dem Träger der Sozialhilfe überhaupt Ersatz? Nur, wenn die Sozialhilfe wegen derselben Krankheit oder Mutterschaft oder
    desselben Dienstunfalles (derselben Berufskrankheit) gewährt wurde, auf den sich der Anspruch gründet (Fälle durch Nummern unterschieden).
    @key p122/abs1/satz1
    @key p122/abs1/z1
    @key p122/abs1/z2 -/
def ersatzDemGrunde (sozialhilfeWegenFall anspruchAusFall : Nat) : Bool := ersatzAusSelbemGrund sozialhilfeWegenFall anspruchAusFall

/-- § 122 Abs 2: Aus welcher Leistung wird ersetzt? Bestattungskosten aus dem Teilersatz (Unfallversicherung), Krankheit und Mutterschaft aus der
    Krankenversicherung, Dienstunfall und Berufskrankheit aus der Unfallversicherung; anderes nicht (`none`).
    @key p122/abs2/satz1
    @key p122/abs2/z1
    @key p122/abs2/z2
    @key p122/abs2/z3 -/
def zweig122 : Sozialhilfeleistung → Option Zweig
  | .bestattung | .wegenArbeitsunfall => some .unfallversicherung
  | .wegenKrankheit => some .krankenversicherung
  | .sonstige => none

/-! ## Abzug und Fristen (§§ 123, 124) -/

/-- § 123: Die Anstalt zieht die aufgewendeten Beträge von ihren Leistungen ab, bei wiederkehrenden Geldleistungen jeweils höchstens die Hälfte
    der fälligen Leistung; ohne Zustimmung der unterstützten Person.
    @key p123/t1/satz1
    @key p123/t1/satz2 -/
def abzug123 (offenerBetrag leistung : Nat) (wiederkehrend zugestimmt : Bool) : Nat := abzug329 offenerBetrag leistung wiederkehrend zugestimmt

/-- § 124 Abs 1: Sachleistungsersatz spätestens sechs Monate nach Ablauf der Leistung der Sozialhilfe.
    @key p124/abs1 -/
def sachErsatzRechtzeitig124 (leistungsende geltend : Datum) : Wertung := sachErsatzRechtzeitig leistungsende geltend

/-- § 124 Abs 2: Für Geldleistungen Anzeige der Sozialhilfeleistung binnen zwei Wochen nach der Zuerkennung (bei späterer Kenntnis des Anspruchs
    binnen zwei Wochen danach) und Geltendmachung binnen zwei Monaten ab der Benachrichtigung vom Anfall. Beides ist nötig, allein genügt es nicht
    (Anspruch nach §§ 121, 122 ist eigens zu prüfen).
    @key p124/abs2/satz1
    @key p124/abs2/z1
    @key p124/abs2/z2 -/
def geldErsatzRechtzeitig124 (zuerkennung : Datum) (kenntnis : Option Datum) (anzeige benachrichtigung geltend : Datum) : Wertung :=
  geldErsatzRechtzeitig zuerkennung kenntnis anzeige benachrichtigung geltend

/-! ## Sätze -/

/-- § 118 Abs 3: Nie mehr als der eigene Aufwand und nie mehr als der fremde. -/
theorem bkuvg_ersatz_traeger_gedeckelt (a e : Nat) :
    ersatz118 true a e = some (min a e) ∧ min a e ≤ a ∧ min a e ≤ e :=
  ⟨rfl, Nat.min_le_left a e, Nat.min_le_right a e⟩

/-- § 121 Abs 3: Auch ohne Angehörige und bei beliebigen Kosten bleibt mindestens ein Fünftel der Rente. -/
theorem bkuvg_rente_im_heim_mindestens_ein_fuenftel (jahr r v : Nat) (x : Nat) (h : uebergang121 true true jahr r v [] = some x) :
    x ≤ r * 80 / 100 := by
  simp [uebergang121, uebergang324, uebergangVorRichtsatz, grenzeProzent] at h
  omega

/-- § 123: Bei wiederkehrenden Leistungen bleibt die Hälfte, ein Rest wird nicht mitabgezogen. -/
theorem bkuvg_abzug_halbe_leistung (o l : Nat) (z : Bool) : abzug123 o l true z ≤ l / 2 := by
  simp [abzug123, abzug329]
  omega

/-! ## Beispiele -/

/-- § 118: eigener Aufwand begrenzt; ohne fremde Zuständigkeit nichts geregelt; sechs Jahre ab der letzten Leistung. -/
example : ersatz118 true 500 300 = some 300 ∧ ersatz118 true 200 300 = some 200 ∧ ersatz118 false 500 300 = none ∧
    rechtzeitig118 ⟨2021, 3, 2⟩ ⟨2027, 3, 2⟩ = some .ja ∧ rechtzeitig118 ⟨2021, 3, 2⟩ ⟨2027, 3, 3⟩ = some .nein := by decide +kernel

/-- § 118b: 1 000 Euro Rehabilitationsgeld ergeben 76,50 Euro Beitrag; ohne B-KUVG-Krankenversicherung oder ohne Bezug nichts. Fälligkeit. -/
example : rehaErsatz true true 100000 5000 = some (100000, 5000, 7650) ∧ rehaErsatz false true 100000 5000 = none ∧
    rehaErsatz true false 100000 5000 = none ∧ rehaErsatzFaelligBis ⟨2027, 1, 31⟩ = ⟨2027, 2, 28⟩ ∧
    rehaErsatzFaelligBis ⟨2027, 3, 1⟩ = ⟨2027, 4, 30⟩ ∧ rehaErsatzFaelligBis ⟨2027, 12, 15⟩ = ⟨2028, 1, 31⟩ := by decide +kernel

/-- § 119: Hilfe, Fristwahrung und Daten. -/
example : hilfePflicht true true = ja ∧ hilfePflicht false true = offen ∧ hilfePflicht true false = offen ∧
    antragFristwahrend true ⟨2027, 2, 1⟩ ⟨2027, 2, 1⟩ = ja ∧ antragFristwahrend true ⟨2027, 2, 2⟩ ⟨2027, 2, 1⟩ = nein ∧
    antragFristwahrend false ⟨2027, 2, 1⟩ ⟨2027, 2, 1⟩ = offen ∧ datenumfasst119 .ersatzansprueche = ja ∧
    datenumfasst119 .sonstiges = offen ∧ sozialhilfePflichtBeruehrt = nein := by decide +kernel

/-- § 121 Abs 1 und 2: Geld nur im Verfahren oder bei Verzug, Sachleistung ohne diese Schranke, gedeckelt; Angehörige offen. -/
example : ersatz121 false true true true false 90000 70000 = some 70000 ∧ ersatz121 false true true false true 50000 70000 = some 50000 ∧
    ersatz121 false true true false false 50000 70000 = some 0 ∧ ersatz121 false true false false false 500 400 = some 400 ∧
    ersatz121 false true false false false 300 400 = some 300 ∧ ersatz121 false false true true true 500 400 = some 0 ∧
    ersatz121 true true true true true 500 400 = none := by decide

/-- § 121 Abs 3: Rente 1 500 Euro, Heimkosten 3 000 Euro: ohne Angehörige gehen 1 200 Euro über. Mit einem Angehörigen höchstens 750 Euro,
    mit zweien höchstens 600 Euro (der Richtsatz 2026 von 1 308,39 Euro ist erreicht). Reicht das Einkommen des Angehörigen nicht, vermindert
    sich der Übergang; im Jahr ohne bekannten Richtsatz offen; ohne Unterbringung nichts. -/
example : uebergang121 true true 2026 150000 300000 [] = some 120000 ∧
    uebergang121 true true 2026 150000 300000 [(75000, 90000)] = some 75000 ∧
    uebergang121 true true 2026 150000 300000 [(90000, 90000), (75000, 90000)] = some 60000 ∧
    uebergang121 true true 2026 150000 300000 [(75000, 40000)] = some 59161 ∧
    uebergang121 true true 2030 150000 300000 [(75000, 40000)] = none ∧ uebergang121 true true 2030 150000 100000 [] = some 100000 ∧
    uebergang121 true false 2026 150000 300000 [] = some 0 ∧ uebergang121 false true 2026 150000 300000 [] = some 0 := by decide

/-- § 121 Abs 3 Satz 4 und Abs 4. -/
example : direktAnAngehoerige 1 = offen ∧ direktAnAngehoerige 0 = nein ∧ bundAnstelleSozialhilfe true true = true ∧
    bundAnstelleSozialhilfe false true = false ∧ bundAnstelleSozialhilfe true false = false ∧ direktAnEinrichtung true = offen ∧
    direktAnEinrichtung false = nein := by decide

/-- § 122: Grund und Zweig. -/
example : ersatzDemGrunde 3 3 = true ∧ ersatzDemGrunde 3 4 = false ∧ zweig122 .bestattung = some .unfallversicherung ∧
    zweig122 .wegenArbeitsunfall = some .unfallversicherung ∧ zweig122 .wegenKrankheit = some .krankenversicherung ∧
    zweig122 .sonstige = none := by decide

/-- § 123: halbe Leistung bei wiederkehrender, sonst bis zur ganzen. -/
example : abzug123 90000 100000 true false = 50000 ∧ abzug123 90000 100000 false false = 90000 ∧ abzug123 200000 100000 false true = 100000 := by
  decide

/-- § 124: sechs Monate und zwei Wochen, zwei Monate; bei späterer Kenntnis ab dieser. -/
example : sachErsatzRechtzeitig124 ⟨2027, 1, 5⟩ ⟨2027, 7, 5⟩ = ja ∧ sachErsatzRechtzeitig124 ⟨2027, 1, 5⟩ ⟨2027, 7, 6⟩ = nein ∧
    sachErsatzRechtzeitig124 ⟨2027, 1, 4⟩ ⟨2027, 7, 5⟩ = offen ∧
    geldErsatzRechtzeitig124 ⟨2027, 3, 1⟩ none ⟨2027, 3, 15⟩ ⟨2027, 4, 1⟩ ⟨2027, 6, 1⟩ = ja ∧
    geldErsatzRechtzeitig124 ⟨2027, 3, 1⟩ none ⟨2027, 3, 16⟩ ⟨2027, 4, 1⟩ ⟨2027, 6, 1⟩ = nein ∧
    geldErsatzRechtzeitig124 ⟨2027, 3, 1⟩ (some ⟨2027, 3, 10⟩) ⟨2027, 3, 24⟩ ⟨2027, 4, 1⟩ ⟨2027, 6, 1⟩ = ja ∧
    geldErsatzRechtzeitig124 ⟨2027, 3, 1⟩ none ⟨2027, 3, 15⟩ ⟨2027, 4, 1⟩ ⟨2027, 6, 2⟩ = nein := by decide +kernel

end AustrianLawLean.BKUVG.TraegerSozialhilfe
