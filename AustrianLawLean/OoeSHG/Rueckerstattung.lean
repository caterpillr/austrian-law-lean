import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.GrundverkehrFrist
import AustrianLawLean.OoeSHG.Ersatz

/-!
# Oberösterreichisches Sozialhilfegesetz 1998: Einstellung, Anzeigepflicht, Rückerstattung (§§ 27 und 28 Oö. SHG)

Fassung: RIS, Landesrecht Oberösterreich, Stand 25. Dezember 2026, CC BY 4.0. Gesetzesnummer 10000617. § 27 `LOO40006690`
(ab 1. Februar 2006), § 28 `LOO40018739` (ab 1. Jänner 2018).

Zitate (wörtlich, Auszüge):
* **§ 27 Abs 1:** „Wenn eine der Voraussetzungen für den Anspruch auf soziale Hilfe wegfällt, ist die Leistung mit Bescheid
  einzustellen. Dies gilt auch dann, wenn der Hilfebedürftige seinen Hauptwohnsitz, in Ermangelung eines solchen seinen Aufenthalt,
  in den örtlichen Zuständigkeitsbereich einer anderen Bezirksverwaltungsbehörde verlegt, sofern es sich nicht um eine soziale Hilfe
  im Sinn des § 17 Abs. 5 handelt.“
* **§ 27 Abs 2:** „Wenn sich eine für das Ausmaß sozialer Hilfe maßgebende Voraussetzung ändert, ist die Leistung mit Bescheid neu
  zu bemessen.“
* **§ 28 Abs 1:** „jede ihr bzw. ihm bekannte Änderung der für die Hilfeleistung maßgeblichen Umstände, insbesondere Änderungen der
  Einkommens-, Familien- oder Wohnverhältnisse sowie Aufenthalte in Kranken- oder Kuranstalten, binnen zwei Wochen bei jener
  Bezirksverwaltungsbehörde anzuzeigen“
* **§ 28 Abs 2:** „Hilfebedürftige oder deren gesetzliche Vertreter, denen soziale Hilfe wegen Verletzung der Anzeigepflicht nach
  Abs. 1 oder wegen bewußt unwahrer Angaben oder bewußter Verschweigung wesentlicher Tatsachen zu Unrecht zugekommen ist, haben
  diese rückzuerstatten oder dafür angemessenen Ersatz zu leisten.“
* **§ 28 Abs 5:** „Die Rückerstattung kann in angemessenen Teilbeträgen bewilligt werden, wenn sie auf andere Weise nicht möglich
  oder der rückerstattungspflichtigen Person nicht zumutbar ist.“
* **§ 28 Abs 6:** „Die Rückerstattung kann teilweise oder gänzlich nachgesehen werden, wenn 1. durch sie der Erfolg sozialer Hilfe
  gefährdet wird, 2. sie zu besonderen Härten für die rückerstattungspflichtige Person führt oder 3. das Verfahren mit einem Aufwand
  verbunden ist, der in keinem Verhältnis zu der zu Unrecht in Anspruch genommenen sozialen Hilfe steht.“

## Geltungsbeginn

§ 28 in der früheren Fassung (`LOO40011510`, bis 31. Dezember 2017) nannte in Abs 1 auch die Vermögensverhältnisse. Die Funktionen
zur Anzeige und zur Rückerstattung nehmen den Tag der Kenntnis oder des Bezugs und antworten vor dem 1. Jänner 2018 mit `none`.

## Lesarten

* `anzeige` ist der Tag des Einlangens. Die Aufgabe zur Post (§ 33 Abs 3 AVG) ist nicht modelliert.
* Die zwei Wochen beginnen mit der Kenntnis der Änderung (‚jede ihr bekannte Änderung … binnen zwei Wochen‘).
* Ob ein Ende an einem freien Tag auf den nächsten Werktag rückt, ordnet § 28 nicht ausdrücklich an; § 23 verweist für das
  behördliche Verfahren auf das AVG. Zwischen dem rechnerischen Ende und dem Werktag nach § 33 Abs 2 AVG ist die Antwort offen.
* **COVID-19:** § 2 Abs 1 des Verwaltungsrechtlichen COVID-19-Begleitgesetzes (`NOR40222503`) nennt Antrags-, Entscheidungs- und
  Verjährungsfristen, keine Anzeigepflichten; § 1 Abs 1 unterbricht Fristen in anhängigen Verfahren bis 30. April 2020. Ob das für die
  zwei Wochen gilt, ist nicht entschieden: Berührt die Frist den 22. März bis 30. April 2020 und wäre die Anzeige sonst verspätet, ist
  sie bis zwei Wochen nach dem 1. Mai 2020 (15. Mai) `offen`.
* § 28 Abs 2 verlangt beides: Die Hilfe kam zu Unrecht zu und eine der drei genannten Ursachen. Die Ursächlichkeit steckt in den
  Eingaben.

## Abgrenzung

Für die Sozialhilfe zum Lebensunterhalt und Wohnen gilt das Oö. Sozialhilfe-Ausführungsgesetz mit eigenen Regeln über die
Rückerstattung; sie sind hier nicht gerechnet.

## Rechtsprechung

Abfragen `judikatur "SHG Oö 1998 §27"` und `§28` beim VwGH (RIS, 25. Dezember 2026): je 0 Treffer.

## Befunde

* **Ohne eine der drei Ursachen keine Rückerstattung nach Abs 2 (`ohne_ursache_keine`)**, auch wenn die Hilfe zu Unrecht zukam.
* **Drei Gründe für die Nachsicht (`nachsicht_drei_gruende`):** Jeder genügt. Nach dem Wortlaut ‚kann‘ § 28 Abs 6 nachsehen, § 52 Abs 5
  beim Kostenersatz dagegen ‚ist nachzusehen‘.
* **Umzug in einen anderen Bezirk beendet die Hilfe nicht beim Heim (`umzug_heim`).**

## Nicht modelliert

* § 28 Abs 3, 4 und 7 (Vergleich, Bescheid, Hinweis), § 26 (Beschwerdeverfahren), § 25 (Bescheide; nach § 25 Abs 3 braucht eine Neubemessung
  wegen Gesetzes-, Verordnungs- oder Pensionsanpassungen keinen Bescheid, § 27 Abs 2 lässt das unberührt: `folge` sagt nur, dass neu
  bemessen wird, nicht in welcher Form).
* § 27 Abs 1 letzter Satz (eine endgültig nicht mehr in Anspruch genommene Leistung gilt als eingestellt).
* Was „maßgeblich“ ist (Eingabe).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 27 und 28 Oö. SHG 1998 (Einstellung, Anzeige, Rückerstattung) | `ooe_anzeige_zwei_wochen`, `nachsicht_drei_gruende`

namespace AustrianLawLean.OoeSHG.Rueckerstattung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (fristendeAvg33)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder)

/-! ## Einstellung und Neubemessung (§ 27) -/

/-- Was mit der laufenden Leistung geschieht. -/
inductive Folge where
  | einstellen
  | neuBemessen
  | weiter
deriving DecidableEq

/-- § 27: `voraussetzungWeg` (eine Anspruchsvoraussetzung fällt weg), `umzug` (Hauptwohnsitz oder Aufenthalt in einen anderen
    Zuständigkeitsbereich), `stationaerNach17Abs5` (Hilfe im Sinn des § 17 Abs 5, etwa im Heim), `ausmassGeaendert`. Die Einstellung geht vor. -/
def folge (voraussetzungWeg umzug stationaerNach17Abs5 ausmassGeaendert : Bool) : Folge :=
  if voraussetzungWeg || (umzug && !stationaerNach17Abs5) then .einstellen
  else if ausmassGeaendert then .neuBemessen
  else .weiter

/-- **Die Hilfe im Heim folgt dem Umzug** (ausgewiesen, entfaltet `folge`): Bei Hilfe nach § 17 Abs 5 führt der Wechsel des Zuständigkeitsbereichs allein nicht zur
    Einstellung. -/
theorem umzug_heim (a : Bool) : folge false true true a ≠ .einstellen := by
  cases a <;> decide

example : folge false true true false ≠ .einstellen := umzug_heim false
example : folge false true false false = .einstellen ∧ folge true false true false = .einstellen ∧
    folge false false false true = .neuBemessen ∧ folge false false false false = .weiter := by decide

/-! ## Anzeigepflicht (§ 28 Abs 1) -/

/-- § 28 Abs 1: Rechnerisches Ende der zwei Wochen ab der Kenntnis (Lesart, siehe Kopf). -/
def anzeigeEnde (bekannt : Datum) : Datum := bekannt.plusTage 14

/-- § 28 Abs 1: War die Anzeige am `anzeige` rechtzeitig? `bekannt`: Tag der Kenntnis der maßgeblichen Änderung. Zwischen dem rechnerischen
    Ende und dem Werktag nach § 33 Abs 2 AVG ist offen; ebenso im Frühjahr 2020 bis 15. Mai (siehe Kopf). `none` vor 2018 und bei
    einer Anzeige vor der Kenntnis. -/
def anzeigeRechtzeitig (bekannt anzeige : Datum) : Option Wertung :=
  if Datum.lt bekannt Ersatz.giltAb || Datum.lt anzeige bekannt then none
  else some (Grundlagen.GrundverkehrFrist.offenBis
    (if Datum.le anzeige (anzeigeEnde bekannt) then .ja
      else if Datum.le anzeige (fristendeAvg33 (anzeigeEnde bekannt)) then .offen
      else .nein)
    (Grundlagen.GrundverkehrFrist.beruehrt2020 bekannt (anzeigeEnde bekannt))
    (Grundlagen.GrundverkehrFrist.endeAvgOderArt5 (Grundlagen.GrundverkehrFrist.covidNeubeginn.plusTage 14)) anzeige)

/-- **Zwei Wochen:** Kenntnis am Montag, 2. März 2026: am 16. März rechtzeitig, am 17. nicht. Kenntnis am Samstag, 7. März: Das
    rechnerische Ende ist Samstag, 21. März; der Montag danach ist offen, der Dienstag zu spät. -/
theorem ooe_anzeige_zwei_wochen :
    anzeigeRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 16⟩ = some .ja ∧ anzeigeRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 17⟩ = some .nein ∧
      anzeigeRechtzeitig ⟨2026, 3, 7⟩ ⟨2026, 3, 21⟩ = some .ja ∧ anzeigeRechtzeitig ⟨2026, 3, 7⟩ ⟨2026, 3, 23⟩ = some .offen ∧
      anzeigeRechtzeitig ⟨2026, 3, 7⟩ ⟨2026, 3, 24⟩ = some .nein ∧ anzeigeRechtzeitig ⟨2017, 12, 31⟩ ⟨2018, 1, 2⟩ = none := by
  decide +kernel

/-- **COVID-19:** Kenntnis am 15. März 2020: die zwei Wochen berühren den Zeitraum; bis 15. Mai offen, danach nein. Kenntnis am
    2. März 2020: nicht berührt. Eine Anzeige vor der Kenntnis ist unmöglich. -/
example : anzeigeRechtzeitig ⟨2020, 3, 15⟩ ⟨2020, 4, 15⟩ = some .offen ∧ anzeigeRechtzeitig ⟨2020, 3, 15⟩ ⟨2020, 5, 15⟩ = some .offen ∧
    anzeigeRechtzeitig ⟨2020, 3, 15⟩ ⟨2020, 5, 16⟩ = some .nein ∧ anzeigeRechtzeitig ⟨2020, 3, 2⟩ ⟨2020, 3, 18⟩ = some .nein ∧
    anzeigeRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 1⟩ = none ∧ anzeigeRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ = some .ja := by decide +kernel

/-! ## Rückerstattung (§ 28 Abs 2) -/

/-- § 28 Abs 2: Rückerstattung oder angemessener Ersatz. `zuUnrecht`: die Hilfe kam zu Unrecht zu; die drei Ursachen: Verletzung der
    Anzeigepflicht, bewusst unwahre Angaben, bewusste Verschweigung wesentlicher Tatsachen. `bezug`: Tag, an dem die Hilfe zukam.
    `none` vor 2018. -/
def rueckerstattung (bezug : Datum) (zuUnrecht anzeigeVerletzt unwahr verschwiegen : Wertung) : Option Wertung :=
  if Datum.lt bezug Ersatz.giltAb then none
  else some (und zuUnrecht (oder anzeigeVerletzt (oder unwahr verschwiegen)))

/-- Ausgewiesen (entfaltet `rueckerstattung`). **Ohne Ursache keine Rückerstattung nach Abs 2,** auch wenn die Hilfe zu Unrecht zukam; und ohne Unrecht keine, trotz Ursache. -/
theorem ohne_ursache_keine (t : Datum) (u a w v : Wertung) (h : ¬ Datum.lt t Ersatz.giltAb = true) :
    rueckerstattung t u .nein .nein .nein = some .nein ∧ rueckerstattung t .nein a w v = some .nein := by
  unfold rueckerstattung
  rw [ite_eq_right h, ite_eq_right h]
  cases u <;> cases a <;> cases w <;> cases v <;> exact ⟨rfl, rfl⟩

example : rueckerstattung ⟨2026, 3, 1⟩ .ja .nein .nein .nein = some .nein :=
  (ohne_ursache_keine _ .ja .ja .ja .ja (by decide +kernel)).1
example : rueckerstattung ⟨2026, 3, 1⟩ .ja .ja .nein .nein = some .ja ∧ rueckerstattung ⟨2026, 3, 1⟩ .ja .nein .ja .nein = some .ja ∧
    rueckerstattung ⟨2026, 3, 1⟩ .ja .nein .nein .ja = some .ja ∧ rueckerstattung ⟨2026, 3, 1⟩ .ja .offen .nein .nein = some .offen ∧
    rueckerstattung ⟨2017, 12, 31⟩ .ja .ja .ja .ja = none := by decide +kernel

/-! ## Teilbeträge und Nachsicht (§ 28 Abs 5 und 6) -/

/-- § 28 Abs 5: Teilbeträge sind erlaubt, wenn die Rückerstattung auf andere Weise nicht möglich oder nicht zumutbar ist
    („kann“: Befugnis). -/
def teilbetraegeErlaubt (nichtAndersMoeglich unzumutbar : Wertung) : Wertung := oder nichtAndersMoeglich unzumutbar

example : teilbetraegeErlaubt .ja .nein = .ja ∧ teilbetraegeErlaubt .nein .ja = .ja ∧ teilbetraegeErlaubt .nein .nein = .nein ∧
    teilbetraegeErlaubt .offen .nein = .offen := by decide

/-- § 28 Abs 6: Nur ob eine Nachsicht erlaubt ist (die Behörde hat Ermessen, ein Anspruch auf Nachsicht folgt daraus nicht). -/
def nachsichtErlaubt (erfolgGefaehrdet haerte aufwand : Wertung) : Wertung := oder erfolgGefaehrdet (oder haerte aufwand)

/-- **Jeder der drei Gründe genügt,** dass die Nachsicht erlaubt ist. -/
theorem nachsicht_drei_gruende :
    nachsichtErlaubt .nein .nein .nein = .nein ∧ nachsichtErlaubt .ja .nein .nein = .ja ∧
      nachsichtErlaubt .nein .ja .nein = .ja ∧ nachsichtErlaubt .nein .nein .ja = .ja := by decide

/-- Erster Tag der Geltung des § 28. -/
example : anzeigeRechtzeitig ⟨2018, 1, 1⟩ ⟨2018, 1, 2⟩ = some .ja := by decide +kernel

end AustrianLawLean.OoeSHG.Rueckerstattung
