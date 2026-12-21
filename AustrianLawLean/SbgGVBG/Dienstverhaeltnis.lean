import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.GemVBG.Frist

/-!
# Gemeinde-Vertragsbedienstetengesetz 2001 Salzburg (Gem-VBG): Probezeit, Befristung, Kündigung, Kündigungsfristen

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Salzburger Gemeinde-Vertragsbedienstetengesetz 2001 (Gesetzesnummer 20000153), Gesamtfassung vom
21. Dezember 2026 (Landesrecht konsolidiert, abgerufen über die Webseite des RIS).
Wortlaut der Bestimmungen mit Dokumentnummer (`LSB…`) und Inkrafttreten der geltenden Fassung:

**§ 10a Gem-VBG (LSB40027299, in Kraft seit 8. Juli 2023):** „Ein Dienstverhältnis auf Probe kann nur für die
Höchstdauer von drei Monaten eingegangen werden. Die Dauer der Probezeit muss im Verhältnis zur erwarteten Dauer des
Vertrags und der Art der Tätigkeit stehen. Bei einer Vertragsverlängerung für dieselbe Funktion und dieselben
Aufgaben gilt für das Dienstverhältnis keine neue Probezeit.“

**§ 11 Abs 1 Gem-VBG (LSB40026929, in Kraft seit 1. Jänner 2023, Auszug):** „Ein Dienstverhältnis, das auf
bestimmte Zeit eingegangen worden ist, kann auf bestimmte Zeit zweimal verlängert werden; diese Verlängerungen dürfen
insgesamt zwei Jahre nicht überschreiten.“ **§ 11 Abs 2 (Auszug):** „Wird das Dienstverhältnis über die im Abs 1 und 1a
geregelten Zeiträume fortgesetzt, wird es von da ab so angesehen, wie wenn es von Anfang an auf unbestimmte Zeit
eingegangen worden wäre.“

**§ 116 Abs 1 Gem-VBG (LSB40031481, in Kraft seit 1. August 2026, Auszug):** „Das Dienstverhältnis kann unter Einhaltung
der im § 117 geregelten Fristen schriftlich gekündigt werden. Wenn das Dienstverhältnis ununterbrochen zwei Jahre
gedauert hat, müssen bei einer Kündigung durch die Gemeinde die Gründe dafür angegeben werden. Auch befristete
Dienstverhältnisse können durch die oder den Vertragsbediensteten jederzeit gekündigt werden. Von Seiten der Gemeinde
können befristete Dienstverhältnisse nach Ablauf eines Jahres binnen eines weiteren Jahres ohne Angabe von Gründen und
danach unter der Angabe von Gründen durch Kündigung aufgelöst werden.“

**§ 117 Gem-VBG (LSB40026972, in Kraft seit 1. Jänner 2023, Wortlaut vollständig):** „Die Kündigungsfrist beträgt für
beide Teile nach einer Dauer des Dienstverhältnisses von weniger als 6 Monaten 1 Woche, 6 Monaten 2 Wochen, 1 Jahr
1 Monat, 2 Jahren 2 Monate, 5 Jahren 3 Monate, 10 Jahren 4 Monate, 15 Jahren 5 Monate. Die Kündigungsfrist hat, wenn sie
nach Wochen bemessen ist, mit dem Ablauf einer Kalenderwoche, wenn sie nach Monaten bemessen ist, mit dem Ablauf eines
Kalendermonats zu enden. Bei der Berechnung der Kündigungsfrist ist § 113 Abs. 10 sinngemäß anzuwenden.“

## Lesarten

* **Dauer in vollen Monaten (Lesart):** Die Gesetze nennen Dauern in Monaten und Jahren. Das Modell rechnet mit vollen
  Monaten (`dauerMonate : Nat`). Ob ein angefangener Monat zählt, sagt der Text nicht; die Grenzen der Befristung rechnen
  deshalb auch mit vollen Monaten. Die Zurechnung früherer Dienstzeiten nach § 113 Abs 10 (sinngemäß) ist nicht modelliert; die Dauer ist Eingabe.
* **Probezeit bis zum letzten Tag (Lesart):** Die Probezeit gilt bis einschließlich des Tages `ende`; die Höchstdauer ist
  eingehalten, wenn `ende` vor dem Datum drei Monate nach dem Beginn liegt (`Datum.plusMonate`, Klemmregel bei Monatsenden).
  Beginnt die Probezeit am 1. Jänner, ist der letzte zulässige Tag der 31. März.
* **Klemmregel (offene Zählweise):** Fehlt der Tag des Beginns im Zielmonat, gehen zwei Zählweisen auseinander: Beginn am
  30. November 2026 ergibt als Datum drei Monate danach (geklemmt) den 28. Februar 2027, der letzte Tag wäre dann der 27. Februar;
  zählt man die drei Monate vom Vortag des Beginns (29. November), endet die Frist mit dem 28. Februar. Der Text nennt keine
  Zählweise; das Modell gibt für den geklemmten Tag `offen` aus (`sbg_probezeit_klemmregel`).
* **Dauer seit Beginn (Lesart):** § 116 Abs 1 Satz 4 („nach Ablauf eines Jahres“) wird als Dauer des befristeten
  Dienstverhältnisses seit seinem Beginn gelesen.
* **Keine Begründung vor zwei Jahren (Ausgang ‚nicht geregelt‘):** Der Text ordnet die Angabe der Gründe erst nach zwei
  Jahren an. Ob vorher eine Kündigung ohne Gründe zulässig ist, sagt er nicht ausdrücklich; das Modell gibt deshalb
  ‚nicht geregelt‘ aus und nicht ‚ohne Gründe zulässig‘.
* **Schriftform (nicht abgebildet):** § 116 Abs 1 Satz 1 sagt, dass das Dienstverhältnis schriftlich gekündigt werden
  kann, nicht ausdrücklich, dass es nur schriftlich gekündigt werden darf. Das Modell bildet die Form nicht ab.

## Rechtsprechung

Abgefragt im RIS (Stand 21. Dezember 2026) mit den Suchbegriffen ‚Gemeinde-Vertragsbedienstetengesetz Kündigung‘ (Justiz,
VwGH, LVwG) und ‚Probezeit Gemeinde-Vertragsbedienstete‘ (Justiz). Justiz liefert vier Rechtssätze zum
Vertragsbedienstetenrecht (RS0105940, RS0117960, RS0106298, RS0029652). Zwei davon (RS0105940, RS0029652) haben Beisätze zu
einer Kündigung nach § 116 Abs 2 Z 1 Gem-VBG Salzburg; RS0117960 betrifft das NÖ Gemeinde-Vertragsbedienstetengesetz 1976,
RS0106298 das Steiermärkische Gesetz. Sie sind nicht als Rechtssätze zu den hier modellierten Bestimmungen verwendet. Zur
Probezeit keine Treffer; VwGH und LVwG zur Kündigung: keine Treffer. Dieses Modul stützt sich deshalb auf den Wortlaut.

## Befunde

* **Staffel mit der Dauer nie kürzer (`sbg_frist_monoton`):** Die Kündigungsfrist wird mit der Dauer des
  Dienstverhältnisses nie kürzer. Sie stimmt mit den Staffeln von Tirol und Steiermark überein
  (`AustrianLawLean.GemVBG.Vergleich`).
* **Begründungspflicht nach zwei Jahren (`sbg_begruendung_grenze`):** Im 23. Monat ist die Begründung nicht geregelt,
  im 24. Monat ist sie angeordnet.
* **Probezeit drei Monate (`sbg_probezeit_grenze`):** Eine Probezeit, die am 31. März endet (Beginn am 1. Jänner), ist
  noch zulässig; am 1. April nicht mehr.
* **Befristung (`sbg_befristung_grenze`):** Zweimal verlängern, insgesamt höchstens 24 Monate; 25 Monate sind
  unzulässig, eine dritte Verlängerung ebenso. Die Karenzfälle des Textes sind ein eigener Ausgang, kein `unzulässig`.

## Nicht modelliert

* § 10a Satz 2 (Angemessenheit der Probezeit): nur als Wertung `verhaeltnis` als Parameter, nicht gerechnet.
* § 11 Abs 1 Satz 3 (zweite Karenzvertretung) und Abs 1a und 1b (Verlängerung bei reduzierter Wiederaufnahme der
  Vertretung, Ende mit dem neunten Monat der Dienstverhinderung): nur als Ausnahme-Eingabe `ausnahme`.
* § 116 Abs 1 Satz 1 (Schriftform, Lesart oben), Satz 3 (Kündigung befristeter Verhältnisse durch die Vertragsbediensteten
  jederzeit) und Abs 3 bis 6: nicht modelliert.
* § 116 Abs 2 (Gründe, die die Kündigung rechtfertigen): nur die Begründungspflicht, nicht der Grund selbst.
* § 116 Abs 1 Satz 4: der Ausgang `BefristetKuendigung` gibt die Dauer seit Beginn wieder (Lesart oben); die Frist befristeter
  Verhältnisse ist nicht eigens gerechnet.
* § 113 Abs 10 (Zurechnung früherer Dienstzeiten bei Gebietskörperschaften zur Dauer des Dienstverhältnisses, auf die § 117
  verweist): nicht modelliert; `dauerMonate` ist eine Eingabe.
* § 114 Abs 2 (während der Probezeit von jedem Vertragsteil jederzeit lösbar) und Abs 3 (Kündigung entgegen § 116
  rechtsunwirksam): nicht modelliert.
* § 11 Abs 1 Satz 1 und § 10a Satz 3 (keine neue Probezeit): Satz 3 ist nur als eigene Funktion `keineNeueProbezeit`
  abgebildet und nicht in `probezeitWirksam` verknüpft.
* Entlassung, Auflösung, Dienstfreistellung, Karenz: nicht modelliert.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 10a, 11 Abs 1 und 2, 116 Abs 1, 117 Gem-VBG (Salzburg) | `sbg_frist_monoton`, `sbg_begruendung_grenze`, `sbg_probezeit_grenze`, `sbg_befristung_grenze`

namespace AustrianLawLean.SbgGVBG.Dienstverhaeltnis

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.GemVBG

/-- § 117 Gem-VBG: Kündigungsfrist nach der Dauer des Dienstverhältnisses in vollen Monaten. Staffel: weniger als 6 Monate
1 Woche; 6 Monate 2 Wochen; 1 Jahr 1 Monat; 2 Jahre 2 Monate; 5 Jahre 3 Monate; 10 Jahre 4 Monate; 15 Jahre 5 Monate. -/
def kuendigungsfrist (dauerMonate : Nat) : Frist :=
  if dauerMonate < 6 then .wochen 1
  else if dauerMonate < 12 then .wochen 2
  else if dauerMonate < 24 then .monate 1
  else if dauerMonate < 60 then .monate 2
  else if dauerMonate < 120 then .monate 3
  else if dauerMonate < 180 then .monate 4
  else .monate 5

/-- Ausgang der Begründungspflicht bei Kündigung durch die Gemeinde. Ein eigener Ausgang ‚nicht geregelt‘, weil der Text
vor zwei Jahren keine Begründung anordnet (Schweigen ist nicht ‚keine Begründung nötig‘). -/
inductive Begruendung where
  /-- § 116 Abs 1 Satz 2: die Gründe sind anzugeben. -/
  | pflicht
  /-- Der Text ordnet vor Ablauf von zwei Jahren keine Begründung an. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 116 Abs 1 Satz 2 Gem-VBG: Bei einer Kündigung durch die Gemeinde nach ununterbrochen zwei Jahren sind die Gründe
anzugeben (Dauer in vollen Monaten). -/
def begruendungUnbefristet (dauerMonate : Nat) : Begruendung :=
  if 24 ≤ dauerMonate then .pflicht else .nichtGeregelt

/-- Ausgang der Gemeinde-Kündigung eines befristeten Dienstverhältnisses (§ 116 Abs 1 Satz 4). -/
inductive BefristetKuendigung where
  /-- Nach Ablauf eines Jahres binnen eines weiteren Jahres: ohne Angabe von Gründen. -/
  | ohneGruende
  /-- Danach: unter Angabe von Gründen. -/
  | mitGruenden
  /-- Vor Ablauf eines Jahres sagt der Text nichts zur Gemeinde-Kündigung befristeter Verhältnisse. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 116 Abs 1 Satz 4 Gem-VBG, Lesart: ‚nach Ablauf eines Jahres‘ seit Beginn des befristeten Dienstverhältnisses (in vollen
Monaten). -/
def befristetKuendigungGemeinde (dauerMonate : Nat) : BefristetKuendigung :=
  if dauerMonate < 12 then .nichtGeregelt
  else if dauerMonate < 24 then .ohneGruende
  else .mitGruenden

/-- § 10a Satz 1 Gem-VBG: Die Höchstdauer der Probezeit ist drei Monate. Die Probezeit gilt bis einschließlich des Tages `ende`
(Lesart). `ja`: `ende` liegt vor dem Datum drei Monate nach dem Beginn (`Datum.plusMonate`). Fehlt der Tag des Beginns im
dritten Monat danach (Klemmregel, etwa Beginn am 30. November), ist der geklemmte Tag selbst `offen`: Ob er noch zur Probezeit
gehören darf, hängt an der Zählweise, die der Text nicht nennt (Lesart im Kopf). Später: `nein`. -/
def probezeitHoechstdauerEingehalten (beginn ende : Datum) : Wertung :=
  let grenze := Datum.plusMonate beginn 3
  if Datum.lt ende grenze then .ja
  else if ende = grenze ∧ grenze.tag < beginn.tag then .offen
  else .nein

/-- § 10a Gem-VBG: Die Probezeit ist wirksam, wenn die Höchstdauer eingehalten ist (aus den Daten, Satz 1) und die
Dauer im Verhältnis zur erwarteten Dauer und Art der Tätigkeit steht (Wertung `verhaeltnis`, Satz 2), verknüpft nach Kleene
(`Wertung.und`). Überschreitet die Probezeit die Höchstdauer, ist das Ergebnis `.nein`, auch wenn die Wertung offen ist
(feststehend schlägt offen). -/
def probezeitWirksam (beginn ende : Datum) (verhaeltnis : Wertung) : Wertung :=
  Wertung.und (probezeitHoechstdauerEingehalten beginn ende) verhaeltnis

/-- § 10a Satz 3 Gem-VBG: Bei Verlängerung für dieselbe Funktion und dieselben Aufgaben gilt keine neue Probezeit. `true` heißt:
Satz 3 greift, es gibt keine neue Probezeit; `false` heißt nur, dass Satz 3 nicht greift (der Text regelt dann hier nichts). -/
def keineNeueProbezeit (verlaengerung dieselbeFunktion : Bool) : Bool :=
  verlaengerung && dieselbeFunktion

/-- § 11 Abs 1 Satz 2 und Abs 2 Gem-VBG: höchstens zwei Verlängerungen, die Verlängerungen zusammen höchstens zwei Jahre
(24 Monate); darüber hinaus gilt das Dienstverhältnis als unbefristet. Dauer in vollen Monaten (Lesart). Die Ausnahmen des
Textes (Karenzvertretung, Abs 1a und 1b) sind Tatsachen (`ausnahme`) und ergeben `ausnahmeNichtModelliert`. -/
def befristungVerlaengerung (ausnahme : Bool) (anzahlVerlaengerungen dauerVerlaengerungenMonate : Nat) : BefristungAusgang :=
  if ausnahme then .ausnahmeNichtModelliert
  else if anzahlVerlaengerungen ≤ 2 ∧ dauerVerlaengerungenMonate ≤ 24 then .zulaessig
  else .unzulaessig

/-- Die Staffel wird mit der Dauer nie kürzer (Monotonie über alle Dauern, Ordnungsschlüssel `Frist.schluessel`). -/
theorem sbg_frist_monoton (a b : Nat) (h : a ≤ b) :
    (kuendigungsfrist a).schluessel ≤ (kuendigungsfrist b).schluessel := by
  unfold kuendigungsfrist
  repeat' (first | split)
  all_goals (simp only [Frist.schluessel] <;> omega)

/-- Grenze beidseitig (§ 117): im 5. Monat 1 Woche, im 6. Monat 2 Wochen; im 11. noch 2 Wochen, im 12. 1 Monat; im 23. 1 Monat,
im 24. 2 Monate. -/
theorem sbg_frist_grenzen :
    kuendigungsfrist 5 = .wochen 1 ∧ kuendigungsfrist 6 = .wochen 2 ∧
    kuendigungsfrist 11 = .wochen 2 ∧ kuendigungsfrist 12 = .monate 1 ∧
    kuendigungsfrist 23 = .monate 1 ∧ kuendigungsfrist 24 = .monate 2 := by
  decide

/-- Grenze beidseitig (§ 116 Abs 1 Satz 2): im 23. Monat ist die Begründungspflicht nicht geregelt, im 24. angeordnet. -/
theorem sbg_begruendung_grenze :
    begruendungUnbefristet 23 = .nichtGeregelt ∧ begruendungUnbefristet 24 = .pflicht := by
  decide

/-- Grenze beidseitig (§ 116 Abs 1 Satz 4): befristet im 11. Monat nicht geregelt, im 12. ohne Gründe, im 23. ohne Gründe, im
24. mit Gründen. -/
theorem sbg_befristet_grenze :
    befristetKuendigungGemeinde 11 = .nichtGeregelt ∧ befristetKuendigungGemeinde 12 = .ohneGruende ∧
    befristetKuendigungGemeinde 23 = .ohneGruende ∧ befristetKuendigungGemeinde 24 = .mitGruenden := by
  decide

/-- Grenze beidseitig (§ 10a Satz 1): Beginn am 1. Jänner 2027: letzter zulässiger Tag der Probezeit ist der 31. März 2027, am
1. April nicht mehr. -/
theorem sbg_probezeit_grenze :
    probezeitHoechstdauerEingehalten ⟨2027, 1, 1⟩ ⟨2027, 3, 31⟩ = .ja ∧
    probezeitHoechstdauerEingehalten ⟨2027, 1, 1⟩ ⟨2027, 4, 1⟩ = .nein := by
  decide

/-- Grenze beidseitig (§ 11 Abs 1): 2 Verlängerungen mit zusammen 24 Monaten zulässig, 25 Monate nicht, eine dritte Verlängerung
nicht; der Karenzfall ist ein eigener Ausgang. -/
theorem sbg_befristung_grenze :
    befristungVerlaengerung false 2 24 = .zulaessig ∧ befristungVerlaengerung false 2 25 = .unzulaessig ∧
    befristungVerlaengerung false 3 0 = .unzulaessig ∧ befristungVerlaengerung true 3 0 = .ausnahmeNichtModelliert := by
  decide

/-- Feststehend schlägt offen: eine überschrittene Probezeit ist `.nein`, auch bei offener Wertung. -/
theorem probezeit_ueberschritten_nein (verhaeltnis : Wertung) :
    probezeitWirksam ⟨2027, 1, 1⟩ ⟨2027, 4, 2⟩ verhaeltnis = .nein := by
  have h : probezeitHoechstdauerEingehalten ⟨2027, 1, 1⟩ ⟨2027, 4, 2⟩ = .nein := by decide
  simp [probezeitWirksam, h, Wertung.und]

/-- Beispiel (Nicht-Leerheit): Probezeit bis 31. März 2027 mit angemessener Wertung ist wirksam. -/
example : probezeitWirksam ⟨2027, 1, 1⟩ ⟨2027, 3, 31⟩ .ja = .ja := by decide

/-- Beispiel (Nicht-Leerheit): eine offene Angemessenheit lässt eine eingehaltene Probezeit offen. -/
example : probezeitWirksam ⟨2027, 1, 1⟩ ⟨2027, 3, 1⟩ .offen = .offen := by decide

/-- Beispiel: bei Verlängerung für dieselbe Funktion greift Satz 3 (keine neue Probezeit), bei anderer Funktion greift er nicht. -/
example : keineNeueProbezeit true true = true ∧ keineNeueProbezeit true false = false := by decide

/-- Klemmregel des Kalenders (offene Zählweise): Beginn am 30. November 2026, drei Monate danach ist (geklemmt) der 28. Februar
2027. Der 27. Februar als letzter Tag hält die Höchstdauer ein; der 28. Februar ist offen (zählt man vom Vortag des Beginns,
29. November, endet die Frist am 28. Februar, sonst am 27.); der 1. März hält sie nicht ein. Ohne Klemmregel (Beginn am 1. Jänner)
gibt es keinen offenen Tag: der 1. April ist `nein` (`sbg_probezeit_grenze`). -/
theorem sbg_probezeit_klemmregel :
    probezeitHoechstdauerEingehalten ⟨2026, 11, 30⟩ ⟨2027, 2, 27⟩ = .ja ∧
    probezeitHoechstdauerEingehalten ⟨2026, 11, 30⟩ ⟨2027, 2, 28⟩ = .offen ∧
    probezeitHoechstdauerEingehalten ⟨2026, 11, 30⟩ ⟨2027, 3, 1⟩ = .nein := by
  decide

/-- Beispiel: am offenen Tag der Klemmregel bleibt die Wirksamkeit offen, auch wenn die Angemessenheit bejaht ist; eine verneinte
Angemessenheit entscheidet trotzdem (`nein`). -/
example : probezeitWirksam ⟨2026, 11, 30⟩ ⟨2027, 2, 28⟩ .ja = .offen ∧
    probezeitWirksam ⟨2026, 11, 30⟩ ⟨2027, 2, 28⟩ .nein = .nein := by decide

/-- Beispiel: Kündigung nach 30 Monaten, Frist 2 Monate, mit Begründungspflicht. -/
example : kuendigungsfrist 30 = .monate 2 ∧ begruendungUnbefristet 30 = .pflicht := by decide

end AustrianLawLean.SbgGVBG.Dienstverhaeltnis
