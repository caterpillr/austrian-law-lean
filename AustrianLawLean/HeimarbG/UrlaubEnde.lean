import AustrianLawLean.HeimarbG.Urlaub
import AustrianLawLean.UrlG.Anspruch
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Heimarbeitsgesetz 1960: Vordienstzeiten, Urlaubsantritt, Krankheit im Urlaub, Abfindung und Entschädigung

§§ 20a Abs 2 bis 4, 21 Abs 2 und 4, 21a, 22 Abs 6 und 23 HeimarbG. Ergänzt `HeimarbG.Urlaub` (Entstehen und Ausmaß, Teilung,
Verjährung, Ablöseverbot).

Fassung: RIS, geltende Fassung am 24. Dezember 2026, Heimarbeitsgesetz 1960 (HeimarbG, BGBl. Nr. 105/1961), CC BY 4.0.
§ 20a (`NOR12094757`, seit 1. 1. 1977), § 21 (`NOR12094758`, seit 30. 12. 1992), § 21a (`NOR12094759`, seit 1. 1. 1977), § 22
(`NOR12094760`, seit 30. 12. 1992), § 23 (`NOR40247604`, seit 1. 11. 2022).

Zitate:
* **§ 20a Abs 2 Z 1 HeimarbG:** „die in einem anderen Beschäftigungsverhältnis (Arbeitsverhältnis) im Inland zugebrachte Beschäftigungszeit
  (Dienstzeit), sofern sie mindestens je sechs Monate gedauert hat;“
* **§ 20a Abs 3 HeimarbG:** „Zeiten nach Abs. 2 Z 1, 5 und 6 sind insgesamt nur bis zum Höchstausmaß von fünf Jahren anzurechnen. Zeiten nach Z 2
  sind darüber hinaus bis zu einem Höchstausmaß von weiteren zwei Jahren anzurechnen.“
* **§ 21 Abs 2 HeimarbG:** „Für Zeiträume einer Arbeitsverhinderung gemäß § 25 darf der Urlaubsantritt nicht vereinbart werden, wenn diese
  Arbeitsverhinderung bereits bei Abschluß der Vereinbarung bekannt war. Geschieht dies dennoch, so gilt der Zeitraum der Arbeitsverhinderung
  nicht als Urlaub.“
* **§ 21 Abs 4 Satz 2 HeimarbG:** „Kommt auch dann keine Einigung zustande, so kann der Heimarbeiter den Urlaub zu dem von ihm vorgeschlagenen
  Zeitpunkt antreten, es sei denn, der Auftraggeber hat während eines Zeitraumes, der nicht mehr als acht und nicht weniger als sechs Wochen vor
  dem vom Heimarbeiter vorgeschlagenen Zeitpunkt des Urlaubsantrittes liegen darf, wegen des Zeitpunktes des Urlaubsantrittes die Klage beim
  zuständigen Arbeitsgericht eingebracht.“
* **§ 21a Abs 1 HeimarbG:** „Erkrankt (verunglückt) ein Heimarbeiter während des Urlaubes, ohne dies vorsätzlich oder grob fahrlässig
  herbeigeführt zu haben, so werden auf Werktage fallende Tage der Erkrankung, an denen der Heimarbeiter durch die Erkrankung arbeitsunfähig
  war, auf das Urlaubsausmaß nicht angerechnet, wenn die Erkrankung länger als drei Kalendertage gedauert hat.“
* **§ 21a Abs 2 HeimarbG:** „Übt ein Heimarbeiter während seines Urlaubes eine dem Erholungszweck widersprechende Erwerbstätigkeit aus, so findet
  Abs. 1 keine Anwendung, wenn die Erkrankung (der Unglücksfall) mit dieser Erwerbstätigkeit in ursächlichem Zusammenhang steht.“
* **§ 22 Abs 6 HeimarbG:** „Das Urlaubsentgelt ist bei Antritt des Urlaubes zu zahlen. Wird der Urlaub in Teilen gewährt, so ist bei Antritt jedes
  Teilurlaubes der entsprechende Teil des Urlaubsentgeltes zu zahlen.“
* **§ 23 Abs 2 HeimarbG:** „Wird das Beschäftigungsverhältnis vor Verbrauch des erworbenen Urlaubsanspruches gelöst, so gebührt dem Heimarbeiter
  eine Urlaubsentschädigung in der Höhe des Urlaubsentgeltes, das gebührt hätte, wenn der Urlaub tatsächlich verbraucht worden wäre. Die
  Urlaubsentschädigung umfaßt auch den aliquoten Urlaubszuschuß und die aliquote Weihnachtsremuneration für die Zeit des nicht verbrauchten
  Urlaubes.“
* **§ 23 Abs 4 HeimarbG:** „Endet das Beschäftigungsverhältnis durch den Tod des Heimarbeiters, so gebührt die Urlaubsentschädigung
  beziehungsweise die Abfindung den Erben.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

* §§ 20a und 21a seit 1. 1. 1977, §§ 21 und 22 seit 30. 12. 1992. Für frühere Zeiträume sagt das Modell nichts; Art. II BGBl. Nr. 84/1983 (Urlaubsausmaß
  in den Urlaubszeiträumen 1984 und 1985) ist nicht modelliert.
* § 23 in dieser Fassung seit 1. 11. 2022 (vorher `NOR12094762` mit Abs 3); `beiLoesung` gibt für frühere Lösungen `none`.
* § 23 Abs 1 verweist auf den „gemäß § 22 in Betracht kommenden Hundertsatz“; das Entgelt für den Zeitraum ist eine Eingabe.

## Rechtsprechung

Abgefragt am 24. 12. 2026 (Justiz): Norm ‚HeimarbG §21a‘ und ‚HeimarbG §23‘: je 0 Treffer; Volltext ‚Heimarbeiter Urlaubsentschädigung‘: 2
Treffer (8 ObA 306/95 und 8 ObS 249/00a, beide nicht zu diesen Regeln). Nach §§ 20a, 21 und 22 wurde nicht abgefragt. **Keine Entscheidung zu den
Regeln dieses Moduls gefunden**; sie stützen sich auf den Wortlaut.

## Befunde

* Der Anrechnungskatalog des § 20a Abs 2 und 3 stimmt in den Höchstgrenzen mit § 3 Abs 2 und 3 UrlG überein; das Modell rechnet ihn mit
  `UrlG.Anspruch.Anrechnung.monate`. Ein Beschäftigungsverhältnis von 18 Jahren mit fünf Jahren anderer Beschäftigung und zwei Jahren Schule
  kommt auf 300 Monate, noch zweieinhalb Werktage je Monat; ein Monat mehr gibt drei (`vordienstzeiten_schwelle`).
* Krankheitstage im Urlaub werden nur bei mehr als drei Kalendertagen nicht angerechnet; vier Tage genügen
  (`krankheit_drei_tage_grenze`). Steht fest, dass der Nachweis fehlt, ist das Ergebnis „angerechnet“, auch wenn das
  Verschulden offen ist (`pflichtverletzung_schlaegt_offen`).
* Die Klage des Auftraggebers gegen den Urlaubstermin wirkt nur, wenn sie zwischen acht und sechs Wochen vor dem Antritt eingebracht wird;
  eine frühere oder spätere Klage hindert den Antritt nach § 21 Abs 4 nicht; fällt das Ende auf einen Sonn- oder Feiertag, ist der Tag nach
  dem vorangehenden Werktag offen (`klagefenster`).

## Nicht modelliert

* Der Verbrauch des Urlaubs durch Vereinbarung (§ 21 Abs 1) und die Fortsetzung der Verhandlungen mit dem Betriebsrat als Verfahren (§ 21
  Abs 4 Satz 1): Das Modell nimmt das Scheitern der Einigung als Tatsache.
* Die Höhe der aliquoten Teile von Urlaubszuschuss und Weihnachtsremuneration (§ 23 Abs 2 Satz 2) nach dem Kollektivvertrag: Sie sind
  Eingaben.
* Die Zuordnung zusammenfallender Zeiten (§ 20a Abs 4) zu den Ziffern: Der Aufrufer zählt jede Zeit nur einmal.
* Abs 3 des § 23, aufgehoben mit BGBl. I Nr. 167/2022: Für Lösungen vor dem Außerkrafttreten sagt das Modell nichts (`none`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 20a, 21, 21a, 22, 23 HeimarbG | `vordienstzeiten_schwelle`, `krankheit_drei_tage_grenze`, `klagefenster`, `abfindung_satz_nach_dauer`

namespace AustrianLawLean.HeimarbG.UrlaubEnde

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Anrechnung von Vordienstzeiten (§ 20a Abs 2 bis 4) -/

/-- § 20a HeimarbG: Monate für die Bemessung des Urlaubsausmaßes: die schon zusammengerechneten Monate bei demselben Auftraggeber (die
    Zusammenrechnung nach Abs 1 ist Sache des Aufrufers) plus die angerechneten Zeiten nach Abs 2 innerhalb der Höchstgrenzen des Abs 3 (dieselbe Rechnung wie § 3 Abs 2 und 3 UrlG,
    `UrlG.Anspruch.Anrechnung.monate`; die Lesart zu „darüber hinaus“ steht dort). Zeiten, die zusammenfallen, gibt der Aufrufer nur einmal an
    (Abs 4). -/
def bemessungsMonate (beimAuftraggeber : Nat) (a : UrlG.Anspruch.Anrechnung) : Nat := beimAuftraggeber + a.monate

/-- § 20 Abs 3 mit § 20a HeimarbG: Urlaubsausmaß je Beschäftigungsmonat in halben Werktagen aus den Bemessungsmonaten. **Lesart:** Die nach
    § 20a angerechneten Zeiten zählen auch für die Schwelle „mehr als 25 Jahre“ des § 20 Abs 3, obwohl dieser von der ununterbrochenen Dauer
    spricht. -/
def halbeWerktageJeMonat (beimAuftraggeber : Nat) (a : UrlG.Anspruch.Anrechnung) : Nat :=
  Urlaub.halbeWerktageJeMonat (bemessungsMonate beimAuftraggeber a)

/-- Fünf Jahre andere Beschäftigung (60 Monate) und zwei Jahre Schule (24 Monate). -/
def beispielAnrechnung : UrlG.Anspruch.Anrechnung := { anderesArbeitsverhaeltnis := [60], schule := 24 }

/-- § 20a Abs 2 Z 1 und 2, Abs 3: Schwelle bei 300 Monaten: 216 eigene Monate und 84 angerechnete geben 5 halbe Werktage je Monat, 217 geben 6.
    Ohne die Anrechnung sind es 5. -/
theorem vordienstzeiten_schwelle :
    halbeWerktageJeMonat 216 beispielAnrechnung = 5 ∧ halbeWerktageJeMonat 217 beispielAnrechnung = 6 ∧
    halbeWerktageJeMonat 217 {} = 5 := by decide

/-- § 20a Abs 2 Z 1: Eine andere Beschäftigung zählt nur, wenn sie mindestens sechs Monate gedauert hat. -/
theorem beschaeftigung_ab_sechs_monaten :
    bemessungsMonate 100 { anderesArbeitsverhaeltnis := [5] } = 100 ∧
    bemessungsMonate 100 { anderesArbeitsverhaeltnis := [6] } = 106 := by decide

/-- § 20a Abs 3: Zeiten nach Z 1, 5 und 6 zählen zusammen höchstens fünf Jahre. -/
theorem andere_zeiten_hoechstens_fuenf_jahre (beim : Nat) (z : List Nat) (e : Nat) (s : List Nat) :
    bemessungsMonate beim { anderesArbeitsverhaeltnis := z, entwicklungshilfe := e, selbstaendig := s } ≤ beim + 60 := by
  unfold bemessungsMonate UrlG.Anspruch.Anrechnung.monate
  dsimp only
  generalize UrlG.Anspruch.Anrechnung.einsFuenfSechs _ = x
  omega

/-- Beispiel zu `andere_zeiten_hoechstens_fuenf_jahre`: sieben Jahre Selbstständigkeit zählen wie fünf. -/
example : bemessungsMonate 0 { selbstaendig := [84] } ≤ 0 + 60 := andere_zeiten_hoechstens_fuenf_jahre 0 [] 0 [84]

/-- § 20a Abs 2: Angerechnete Zeiten senken das Urlaubsausmaß nie. -/
theorem anrechnung_nie_weniger (beim : Nat) (a : UrlG.Anspruch.Anrechnung) :
    Urlaub.halbeWerktageJeMonat beim ≤ halbeWerktageJeMonat beim a :=
  Urlaub.ausmass_je_monat_monoton _ _ (Nat.le_add_right _ _)

/-- Beispiel zu `anrechnung_nie_weniger`. -/
example : Urlaub.halbeWerktageJeMonat 250 ≤ halbeWerktageJeMonat 250 beispielAnrechnung := anrechnung_nie_weniger _ _

/-! ## Urlaubsantritt (§ 21 Abs 2 und 4) -/

/-- § 21 Abs 2 HeimarbG: Zählt ein Zeitraum der Arbeitsverhinderung (§ 25), für den der Urlaubsantritt trotzdem vereinbart wurde, als Urlaub?
    War die Verhinderung bei Abschluss der Vereinbarung bekannt, gilt er nicht als Urlaub (`some false`). War sie nicht bekannt, sagt Abs 2
    dazu nichts (`none`; für die Erkrankung während des Urlaubs gilt § 21a). -/
def verhinderungZaehltAlsUrlaub (beiAbschlussBekannt : Bool) : Option Bool :=
  if beiAbschlussBekannt then some false else none

/-- § 21 Abs 2: beide Ausgänge. -/
theorem verhinderung_bekannt :
    verhinderungZaehltAlsUrlaub true = some false ∧ verhinderungZaehltAlsUrlaub false = none := by decide

/-- § 21 Abs 4 HeimarbG: die Tatsachen, von denen der einseitige Urlaubsantritt abhängt. -/
structure Wunsch where
  /-- Ein für den Heimarbeiter zuständiger Betriebsrat ist im Betrieb errichtet. -/
  betriebsrat : Bool
  /-- Länge des gewünschten Urlaubs oder Urlaubsteils in Werktagen. -/
  werktage : Nat
  /-- Tag, an dem der Heimarbeiter den gewünschten Zeitpunkt bekanntgegeben hat. -/
  bekanntgabe : Datum
  /-- Der vorgeschlagene erste Urlaubstag. -/
  antritt : Datum
  /-- Eine Einigung ist zustande gekommen (auch erst unter Beiziehung des Betriebsrats). -/
  einigung : Bool
  /-- Tag, an dem der Auftraggeber wegen des Zeitpunkts geklagt hat (`none`: keine Klage). -/
  klage : Option Datum

/-- § 21 Abs 4 Satz 2 HeimarbG: Liegt die Klage in dem Zeitraum, der nicht mehr als acht und nicht weniger als sechs Wochen vor dem Antritt liegt?
    **Lesart:** Die Wochen sind 56 und 42 Tage vor dem Antrittstag, beide Ränder eingeschlossen. Ist der letzte Tag des Zeitraums ein Samstag,
    Sonntag oder Feiertag, ist bei dieser zurückgerechneten Frist offen, ob der vorangehende Werktag gilt (`Fristfunktion.rueckwaerts`): Eine
    Klage nach dem vorangehenden Werktag bis zum rechnerischen Ende gibt `offen`, nie verschiebt sich das Ende auf den nächsten Werktag. Für Antrittstage vor 2000 rechnet das Modell nicht (`offen`). -/
def klageImFenster (antritt klage : Datum) : Wertung :=
  if antritt.jahr < 2000 then .offen
  else if antritt.toTag ≤ klage.toTag + 56 then
    if klage.toTag ≤ Fristende.vorangehenderWerktag (Fristende.argKalender .offen) (antritt.toTag - 42) then .ja
    else if klage.toTag ≤ antritt.toTag - 42 then .offen
    else .nein
  else .nein

/-- § 21 Abs 4 HeimarbG: Ist die Bekanntgabe „mindestens drei Monate“ vor dem Antritt erfolgt? Zwei Zählweisen: vorwärts (Bekanntgabe plus drei
    Monate nicht später als der Antritt) und zurückgerechnet (Antritt minus drei Monate, mit Klemmung am Monatsende). `ja`, wenn beide
    erfüllt sind und die Bekanntgabe nicht nach dem vorangehenden Werktag des zurückgerechneten Tages liegt; `nein`, wenn beide verfehlt sind;
    sonst `offen` (Monatsende, oder der zurückgerechnete Tag ist ein Sonn- oder Feiertag). Für Tage vor 2000 rechnet das Modell nicht (`offen`). -/
def bekanntgabeRechtzeitig (bekanntgabe antritt : Datum) : Wertung :=
  let j := if antritt.monat ≤ 3 then antritt.jahr - 1 else antritt.jahr
  let m := (antritt.monat + 8) % 12 + 1
  let zurueck : Datum := ⟨j, m, min antritt.tag (Datum.tageImMonat j m)⟩
  let vorwaerts := Datum.le (bekanntgabe.plusMonate 3) antritt
  if j < 2000 || bekanntgabe.jahr < 2000 then .offen
  else if vorwaerts && decide (bekanntgabe.toTag ≤ Fristende.vorangehenderWerktag (Fristende.argKalender .offen) zurueck.toTag) then .ja
  else if vorwaerts || Datum.le bekanntgabe zurueck then .offen
  else .nein

/-- § 21 Abs 4 HeimarbG: Darf der Heimarbeiter den Urlaub ohne Einigung zum vorgeschlagenen Zeitpunkt antreten? Voraussetzungen: Betriebsrat,
    mindestens zwölf Werktage, Bekanntgabe mindestens drei Monate vorher (`bekanntgabeRechtzeitig`), keine Einigung und keine Klage im Zeitfenster. `nein` heißt nur, dass Abs 4 kein einseitiges Recht gibt; dann gilt Abs 1
    (Vereinbarung). -/
def antrittOhneEinigung (w : Wunsch) : Wertung :=
  if w.betriebsrat && decide (12 ≤ w.werktage) && !w.einigung then
    und (bekanntgabeRechtzeitig w.bekanntgabe w.antritt)
      (match w.klage with
      | some k => nicht (klageImFenster w.antritt k)
      | none => .ja)
  else .nein

/-- Muster: Betriebsrat, zwölf Werktage, Bekanntgabe am 1. 3. 2027, Antritt am 1. 8. 2027, keine Einigung, keine Klage. -/
def musterWunsch : Wunsch :=
  { betriebsrat := true, werktage := 12, bekanntgabe := ⟨2027, 3, 1⟩, antritt := ⟨2027, 8, 1⟩, einigung := false, klage := none }

/-- § 21 Abs 4: Muster tritt an; elf Werktage, kein Betriebsrat oder eine Einigung nehmen das einseitige Recht. -/
theorem antritt_voraussetzungen :
    antrittOhneEinigung musterWunsch = .ja ∧ antrittOhneEinigung { musterWunsch with werktage := 11 } = .nein ∧
    antrittOhneEinigung { musterWunsch with betriebsrat := false } = .nein ∧
    antrittOhneEinigung { musterWunsch with einigung := true } = .nein := by decide +kernel

/-- § 21 Abs 4: Zum Antritt am 1. 8. 2027 ist der zurückgerechnete Tag der 1. 5. 2027, ein Samstag und Feiertag. Eine Bekanntgabe am 30. 4.
    genügt, am 1. 5. ist es offen, am 2. 5. ist es zu spät. Beim Antritt am 28. 2. 2027 gehen die Zählweisen für den 30. 11. 2026 auseinander. -/
theorem bekanntgabe_grenze :
    antrittOhneEinigung { musterWunsch with bekanntgabe := ⟨2027, 4, 30⟩ } = .ja ∧
    antrittOhneEinigung { musterWunsch with bekanntgabe := ⟨2027, 5, 1⟩ } = .offen ∧
    antrittOhneEinigung { musterWunsch with bekanntgabe := ⟨2027, 5, 2⟩ } = .nein ∧
    antrittOhneEinigung { musterWunsch with bekanntgabe := ⟨2026, 11, 30⟩, antritt := ⟨2027, 2, 28⟩ } = .offen := by decide +kernel

/-- § 21 Abs 4: Zum Antritt am 1. 8. 2027 liegt das Fenster vom 6. 6. (56 Tage vorher) bis zum 20. 6. (42 Tage vorher, ein Sonntag). Eine Klage
    vom 6. 6. bis Samstag, 19. 6., hindert den Antritt; am 20. 6. ist es offen; am 5. 6. und ab dem 21. 6. hindert sie nicht. -/
theorem klagefenster :
    antrittOhneEinigung { musterWunsch with klage := some ⟨2027, 6, 5⟩ } = .ja ∧
    antrittOhneEinigung { musterWunsch with klage := some ⟨2027, 6, 6⟩ } = .nein ∧
    antrittOhneEinigung { musterWunsch with klage := some ⟨2027, 6, 18⟩ } = .nein ∧
    antrittOhneEinigung { musterWunsch with klage := some ⟨2027, 6, 19⟩ } = .nein ∧
    antrittOhneEinigung { musterWunsch with klage := some ⟨2027, 6, 20⟩ } = .offen ∧
    antrittOhneEinigung { musterWunsch with klage := some ⟨2027, 6, 21⟩ } = .ja ∧
    antrittOhneEinigung { musterWunsch with klage := some ⟨2027, 6, 22⟩ } = .ja := by decide +kernel

/-! ## Erkrankung während des Urlaubs (§ 21a) -/

/-- § 21a Abs 3 Satz 3 bis 5 HeimarbG: die Art des Nachweises bei Wiederaufnahme der Beschäftigung. -/
inductive Nachweis where
  /-- Ärztliches Zeugnis ohne behördliche Bestätigung. -/
  | zeugnis
  /-- Ärztliches Zeugnis mit behördlicher Bestätigung, dass es von einem zugelassenen Arzt stammt. -/
  | zeugnisBehoerdlich
  /-- Bestätigung des zuständigen Krankenversicherungsträgers. -/
  | traeger
  /-- Ärztliches Zeugnis mit der Bestätigung einer Krankenanstalt über die dortige stationäre oder ambulante Behandlung. -/
  | zeugnisAnstalt
  /-- Kein Nachweis. -/
  | keiner
  deriving DecidableEq, Repr

/-- § 21a Abs 3 Satz 3 bis 5: Genügt der Nachweis? Im Ausland braucht das ärztliche Zeugnis die behördliche Bestätigung, außer die Behandlung
    erfolgte in einer Krankenanstalt, deren Bestätigung vorgelegt wird (Satz 5: dann entfällt nur die behördliche Bestätigung, nicht das
    Zeugnis). **Lesart:** Die Bestätigung des Krankenversicherungsträgers (Satz 3)
    genügt auch nach einem Urlaub im Ausland; Satz 4 spricht nur vom ärztlichen Zeugnis. -/
def nachweisGenuegt (imAusland : Bool) : Nachweis → Bool
  | .zeugnis => !imAusland
  | .zeugnisBehoerdlich => true
  | .traeger => true
  | .zeugnisAnstalt => true
  | .keiner => false

/-- § 21a Abs 3: die Ausgänge des Nachweises. -/
theorem nachweis_ausgaenge :
    nachweisGenuegt false .zeugnis = true ∧ nachweisGenuegt true .zeugnis = false ∧
    nachweisGenuegt true .zeugnisBehoerdlich = true ∧ nachweisGenuegt true .zeugnisAnstalt = true ∧
    nachweisGenuegt true .traeger = true ∧ nachweisGenuegt false .keiner = false := by decide

/-- § 21a HeimarbG: die Lage der Erkrankung. Die Wertungen haben keine Voreinstellung außer `offen`. -/
structure Krankheit where
  /-- Dauer der Erkrankung in Kalendertagen. -/
  kalendertage : Nat
  /-- Auf Werktage fallende Tage der Erkrankung, an denen der Heimarbeiter arbeitsunfähig war. -/
  werktageArbeitsunfaehig : Nat
  /-- Vorsätzlich oder grob fahrlässig herbeigeführt (Abs 1). -/
  verschuldet : Wertung := .offen
  /-- Während des Urlaubs eine dem Erholungszweck widersprechende Erwerbstätigkeit (Abs 2). -/
  erwerbGegenErholung : Wertung := .offen
  /-- Die Erkrankung steht mit dieser Erwerbstätigkeit in ursächlichem Zusammenhang (Abs 2). -/
  ursaechlich : Wertung := .offen
  /-- Die Erkrankung wurde nach dreitägiger Dauer unverzüglich mitgeteilt (Abs 3 Satz 1). -/
  unverzueglichMitgeteilt : Wertung := .offen
  /-- Die Mitteilung war aus nicht zu vertretenden Gründen unmöglich und wurde sofort nach Wegfall nachgeholt (Abs 3 Satz 2). -/
  entschuldigtNachgeholt : Wertung := .offen
  /-- Der Nachweis wurde ohne schuldhafte Verzögerung vorgelegt (Abs 3 Satz 3). -/
  rechtzeitigVorgelegt : Wertung := .offen
  /-- Urlaub im Ausland. -/
  imAusland : Bool
  /-- Art des vorgelegten Nachweises. -/
  nachweis : Nachweis

/-- § 21a Abs 3: Sind Mitteilung und Nachweis erfüllt? -/
def pflichtenErfuellt (k : Krankheit) : Wertung :=
  und (oder k.unverzueglichMitgeteilt k.entschuldigtNachgeholt)
    (und k.rechtzeitigVorgelegt (ofBool (nachweisGenuegt k.imAusland k.nachweis)))

/-- § 21a Abs 1 bis 3 HeimarbG: Werden die Krankheitstage nicht auf das Urlaubsausmaß angerechnet? Voraussetzungen: mehr als drei Kalendertage,
    nicht vorsätzlich oder grob fahrlässig herbeigeführt, keine ursächliche Erwerbstätigkeit gegen den Erholungszweck, Pflichten nach Abs 3
    erfüllt. -/
def nichtAnrechnung (k : Krankheit) : Wertung :=
  und (ofBool (decide (3 < k.kalendertage)))
    (und (nicht k.verschuldet) (und (nicht (und k.erwerbGegenErholung k.ursaechlich)) (pflichtenErfuellt k)))

/-- § 21a Abs 1: Zahl der nicht angerechneten Werktage (`none`: offen). -/
def nichtAngerechneteWerktage (k : Krankheit) : Option Nat :=
  if k.kalendertage < k.werktageArbeitsunfaehig then none  -- unmögliche Eingabe: mehr Werktage als Kalendertage
  else match nichtAnrechnung k with
  | .ja => some k.werktageArbeitsunfaehig
  | .nein => some 0
  | .offen => none

/-- Muster: fünf Kalendertage, vier Werktage, alles erfüllt, Inland mit ärztlichem Zeugnis. -/
def musterKrankheit : Krankheit :=
  { kalendertage := 5, werktageArbeitsunfaehig := 4, verschuldet := .nein, erwerbGegenErholung := .nein, ursaechlich := .nein,
    unverzueglichMitgeteilt := .ja, entschuldigtNachgeholt := .nein, rechtzeitigVorgelegt := .ja, imAusland := false, nachweis := .zeugnis }

/-- § 21a Abs 1: Drei Kalendertage genügen nicht, vier genügen. -/
theorem krankheit_drei_tage_grenze :
    nichtAngerechneteWerktage { musterKrankheit with kalendertage := 3, werktageArbeitsunfaehig := 3 } = some 0 ∧
    nichtAngerechneteWerktage { musterKrankheit with kalendertage := 4 } = some 4 := by decide

/-- § 21a Abs 1 bis 3: Jede Ausnahme nimmt die Tage zurück; offenes Verschulden gibt „offen“; die Entschuldigung ersetzt die unverzügliche
    Mitteilung. -/
theorem krankheit_ausnahmen :
    nichtAngerechneteWerktage musterKrankheit = some 4 ∧
    nichtAngerechneteWerktage { musterKrankheit with verschuldet := .ja } = some 0 ∧
    nichtAngerechneteWerktage { musterKrankheit with erwerbGegenErholung := .ja, ursaechlich := .ja } = some 0 ∧
    nichtAngerechneteWerktage { musterKrankheit with erwerbGegenErholung := .ja, ursaechlich := .nein } = some 4 ∧
    nichtAngerechneteWerktage { musterKrankheit with verschuldet := .offen } = none ∧
    nichtAngerechneteWerktage { musterKrankheit with unverzueglichMitgeteilt := .nein, entschuldigtNachgeholt := .ja } = some 4 ∧
    nichtAngerechneteWerktage { musterKrankheit with unverzueglichMitgeteilt := .nein } = some 0 ∧
    nichtAngerechneteWerktage { musterKrankheit with imAusland := true } = some 0 := by decide

/-- § 21a Abs 3 letzter Satz: Fehlt der Nachweis fest, ist die Antwort „angerechnet“, auch wenn alle Wertungen offen sind. -/
theorem pflichtverletzung_schlaegt_offen (k : Krankheit) (h : k.nachweis = .keiner)
    (hm : k.werktageArbeitsunfaehig ≤ k.kalendertage) : nichtAngerechneteWerktage k = some 0 := by
  have hp : pflichtenErfuellt k = .nein := by
    unfold pflichtenErfuellt
    rw [h]
    simp only [nachweisGenuegt, ofBool]
    cases oder k.unverzueglichMitgeteilt k.entschuldigtNachgeholt <;> cases k.rechtzeitigVorgelegt <;> rfl
  have hn : nichtAnrechnung k = .nein := by
    unfold nichtAnrechnung
    rw [hp]
    cases ofBool (decide (3 < k.kalendertage)) <;> cases nicht k.verschuldet <;>
      cases nicht (und k.erwerbGegenErholung k.ursaechlich) <;> rfl
  unfold nichtAngerechneteWerktage
  rw [ite_eq_right (by omega), hn]

/-- Beispiel zu `pflichtverletzung_schlaegt_offen`: nur die Dauer und der fehlende Nachweis stehen fest. -/
example : nichtAngerechneteWerktage { kalendertage := 10, werktageArbeitsunfaehig := 8, imAusland := false, nachweis := .keiner } = some 0 :=
  pflichtverletzung_schlaegt_offen _ rfl (by decide)

/-! ## Urlaubsentgelt bei Teilurlaub (§ 22 Abs 6) -/

/-- § 22 Abs 6 Satz 2 HeimarbG: Anteil des Urlaubsentgelts, der beim Antritt eines Teils von `teil` Werktagen zu zahlen ist. **Lesart:** der
    „entsprechende Teil“ ist der nach Werktagen anteilige, auf ganze Cent abgerundet; `none`, wenn der Teil länger ist als der ganze Urlaub oder
    der Urlaub keine Werktage hat. -/
def teilentgeltCent (gesamtCent teil gesamtWerktage : Nat) : Option Nat :=
  if teil ≤ gesamtWerktage ∧ 0 < gesamtWerktage then some (gesamtCent * teil / gesamtWerktage) else none

/-- § 22 Abs 6: 1 200 € für 30 Werktage: ein Teil von sechs Werktagen 240 €, der Rest von 24 Werktagen 960 €. -/
theorem teilentgelt_beispiel :
    teilentgeltCent 120000 6 30 = some 24000 ∧ teilentgeltCent 120000 24 30 = some 96000 ∧ teilentgeltCent 120000 31 30 = none ∧
    teilentgeltCent 120000 0 0 = none := by decide

/-! ## Abfindung und Urlaubsentschädigung (§ 23) -/

/-- § 23 Abs 1 HeimarbG: Abfindung der Anwartschaft in Cent: der nach § 22 in Betracht kommende Hundertsatz (10 vH oder 12 vH, je nach der
    Gesamtdauer des Beschäftigungsverhältnisses) des Arbeitsentgelts für den durch keinen Urlaubsanspruch erfassten Zeitraum, abgerundet.
    Ob zur Gesamtdauer auch nach § 20a angerechnete Zeiten zählen, entscheidet das Modell nicht: `gesamtMonate` gibt der Aufrufer vor. -/
def abfindungCent (gesamtMonate entgeltNichtErfasstCent : Nat) : Nat :=
  entgeltNichtErfasstCent * (if 300 < gesamtMonate then 12 else 10) / 100

/-- § 23 Abs 1: Der Satz folgt der Gesamtdauer: 300 Monate 10 vH, 301 Monate 12 vH (bei 8 000 € nicht erfasstem Entgelt 800 € und 960 €). -/
theorem abfindung_satz_nach_dauer :
    abfindungCent 300 800000 = 80000 ∧ abfindungCent 301 800000 = 96000 ∧ abfindungCent 3 800000 = 80000 := by decide

/-- § 23 Abs 1 und § 22 Abs 2: Die Abfindung ist der Hundertsatz des Urlaubsentgelts für die Gesamtdauer (`Entgelt.urlaubsentgeltSatz` von
    `Urlaub.halbeWerktageJeMonat`). -/
theorem abfindung_passt_zu_para22 (gesamt entgelt : Nat) :
    ∃ s, Entgelt.urlaubsentgeltSatz (Urlaub.halbeWerktageJeMonat gesamt) = some s ∧ abfindungCent gesamt entgelt = entgelt * s / 100 :=
  ⟨_, Urlaub.satz_passt_zum_ausmass gesamt, rfl⟩

/-- Beispiel zu `abfindung_passt_zu_para22`: 301 Monate, 12 vH. -/
example : ∃ s, Entgelt.urlaubsentgeltSatz (Urlaub.halbeWerktageJeMonat 301) = some s ∧ abfindungCent 301 800000 = 800000 * s / 100 :=
  abfindung_passt_zu_para22 301 800000

/-- § 23 HeimarbG: die Lage bei der Lösung des Beschäftigungsverhältnisses. -/
structure Loesung where
  /-- Tag der Lösung. -/
  tag : Datum
  /-- Gesamtdauer des Beschäftigungsverhältnisses in Monaten. -/
  gesamtMonate : Nat
  /-- Arbeitsentgelt für den durch keinen Urlaubsanspruch erfassten Zeitraum, in Cent. -/
  entgeltNichtErfasstCent : Nat
  /-- Urlaubsentgelt, das für den erworbenen und nicht verbrauchten Urlaub gebührt hätte, in Cent (0, wenn keiner offen ist). -/
  offenesUrlaubsentgeltCent : Nat
  /-- Aliquoter Urlaubszuschuss und aliquote Weihnachtsremuneration für den nicht verbrauchten Urlaub, in Cent (Kollektivvertrag). -/
  aliquoteSonderzahlungenCent : Nat
  /-- Die Lösung erfolgt durch den Tod des Heimarbeiters. -/
  durchTod : Bool
  /-- Verliert der Heimarbeiter nach § 27a Abs 8 die aliquoten Sonderzahlungen (`Aufloesung.verliertSonderzahlungen`)? -/
  verlustNachAbs8 : Wertung

/-- § 23 HeimarbG: Ergebnis: wem wie viel gebührt. -/
structure Ergebnis where
  /-- Abfindung der Anwartschaft (Abs 1) in Cent. -/
  abfindung : Nat
  /-- Urlaubsentschädigung samt aliquoten Sonderzahlungen (Abs 2) in Cent; `none`: offen, ob § 27a Abs 8 die Sonderzahlungen nimmt. -/
  entschaedigung : Option Nat
  /-- Die Ansprüche gebühren den Erben (Abs 4). -/
  anDieErben : Bool
  deriving DecidableEq, Repr

/-- Tag, ab dem § 23 ohne den aufgehobenen Abs 3 gilt: § 23 Abs 3 außer Kraft mit Ablauf des 31. 10. 2022 (BGBl. I Nr. 167/2022). -/
def ohneAbs3Seit : Datum := ⟨2022, 11, 1⟩

/-- § 23 Abs 1, 2 und 4 HeimarbG: Abfindung und Urlaubsentschädigung. Die Abfindung betrifft den nicht erfassten Zeitraum, die Entschädigung den
    erworbenen, nicht verbrauchten Urlaub; **Lesart:** beide können bei einer Lösung zusammentreffen (nicht erfasste Monate nach einem erworbenen,
    offenen Anspruch). § 27a Abs 8 nennt nur die aliquoten Teile nach § 27 Abs 2 letzter Satz; ob der Verlust auch die in Abs 2 enthaltenen Teile
    trifft, ist offen. `none` vor dem Außerkrafttreten des Abs 3, den das Modell nicht abbildet, und wenn bei weniger als sechs Monaten
    Gesamtdauer ein erworbener Urlaub angegeben ist (§ 20 Abs 1: unmögliche Eingabe). -/
def beiLoesung (l : Loesung) : Option Ergebnis :=
  if Datum.lt l.tag ohneAbs3Seit || (decide (l.gesamtMonate < 6) && l.offenesUrlaubsentgeltCent != 0) then none
  else some
    { abfindung := abfindungCent l.gesamtMonate l.entgeltNichtErfasstCent
      entschaedigung :=
        if l.offenesUrlaubsentgeltCent = 0 then some 0
        else if l.verlustNachAbs8 = .nein ∨ l.aliquoteSonderzahlungenCent = 0 then
          some (l.offenesUrlaubsentgeltCent + l.aliquoteSonderzahlungenCent)
        else none
      anDieErben := l.durchTod }

/-- Muster: Lösung am 30. 6. 2027 nach 20 Monaten, 6 000 € noch nicht erfasstes Entgelt, 900 € offenes Urlaubsentgelt, 250 € aliquote
    Sonderzahlungen. -/
def musterLoesung : Loesung :=
  { tag := ⟨2027, 6, 30⟩, gesamtMonate := 20, entgeltNichtErfasstCent := 600000, offenesUrlaubsentgeltCent := 90000,
    aliquoteSonderzahlungenCent := 25000, durchTod := false, verlustNachAbs8 := .nein }

/-- § 23: Muster, Tod (Erben), kein offener Urlaub (keine Entschädigung) und die Grenze zum Außerkrafttreten des Abs 3
    (31. 10. und 1. 11. 2022). -/
theorem loesung_ausgaenge :
    beiLoesung musterLoesung = some ⟨60000, some 115000, false⟩ ∧
    beiLoesung { musterLoesung with durchTod := true } = some ⟨60000, some 115000, true⟩ ∧
    beiLoesung { musterLoesung with offenesUrlaubsentgeltCent := 0 } = some ⟨60000, some 0, false⟩ ∧
    beiLoesung { musterLoesung with verlustNachAbs8 := .ja } = some ⟨60000, none, false⟩ ∧
    beiLoesung { musterLoesung with gesamtMonate := 5 } = none ∧
    beiLoesung { musterLoesung with tag := ⟨2022, 10, 31⟩ } = none ∧
    beiLoesung { musterLoesung with tag := ⟨2022, 11, 1⟩ } = some ⟨60000, some 115000, false⟩ := by decide

/-- § 23 Abs 4: Der Tod ändert nur die Empfänger, nicht die Höhe. -/
theorem tod_aendert_nur_empfaenger (l : Loesung) :
    (beiLoesung { l with durchTod := true }).map (fun e => (e.abfindung, e.entschaedigung)) =
    (beiLoesung { l with durchTod := false }).map (fun e => (e.abfindung, e.entschaedigung)) := by
  unfold beiLoesung
  split <;> rfl

/-- Beispiel zu `tod_aendert_nur_empfaenger`. -/
example : (beiLoesung { musterLoesung with durchTod := true }).map (fun e => (e.abfindung, e.entschaedigung)) =
    (beiLoesung { musterLoesung with durchTod := false }).map (fun e => (e.abfindung, e.entschaedigung)) :=
  tod_aendert_nur_empfaenger _

end AustrianLawLean.HeimarbG.UrlaubEnde
