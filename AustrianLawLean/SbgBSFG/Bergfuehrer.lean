import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Salzburger Bergsportführergesetz: Voraussetzungen der Bewilligung (§ 13 Abs 1, 3)

Fassung: RIS, Landesrecht Salzburg, Gesetzesnummer 20000715, Fassung vom 22. Dezember 2026 (Abruf). Dokumentnummer des § 13:
`LSB40019490`, des § 32: `LSB40012291`, des § 33: `LSB40019494`. Geprüft ist nur die Bewilligung nach § 3 Z 1 (Berg- und Schiführer); die Canyoningführerbewilligung (Z 2) und andere Befugnisse sind
nicht geprüft.

**Geltung:** Die Antworten gelten für Entscheidungstage ab dem 1. Juli 2017; davor nicht erfasst. Das Gesetz selbst trat am 1. April 2011 in
Kraft (§ 32 Abs 1); § 13 Abs 1 und 5 in der verwendeten Fassung LGBl Nr 35/2017 treten nach § 33 Abs 4 „mit Beginn des auf dessen
Kundmachung folgenden Monats in Kraft“ (kundgemacht am 12. Juni 2017).

* **§ 13 Abs 1 (Satz und Z 1 bis 5):** „Bergsportführerbewilligungen gemäß § 3 Z 1 dürfen nur natürlichen Personen erteilt werden, die
  1. eigenberechtigt sind; 2. die österreichische Staatsbürgerschaft besitzen oder andere begünstigte Staatsangehörige im Sinn des § 1
  Abs 2 BQ-AnerG sind; 3. gesundheitlich geeignet und verlässlich sind; 4. ausreichend haftpflichtversichert sind und 5. die fachliche
  Befähigung aufweisen.“
* **§ 13 Abs 3:** „Als nicht verlässlich gelten Personen, die wegen einer vorsätzlichen, mit mehr als einjähriger Freiheitsstrafe
  bedrohten Handlung oder wegen einer strafbaren Handlung gegen fremdes Vermögen oder gegen die Sittlichkeit von einem Gericht
  rechtskräftig verurteilt worden sind, es sei denn, die Verurteilung ist getilgt oder unterliegt der Beschränkung über die Erteilung von
  Auskünften aus dem Strafregister nach tilgungsrechtlichen Vorschriften oder vergleichbaren Vorschriften eines anderen Staates.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Im RIS (Suche bei Lvwg und Vwgh, Rechtssätze und Entscheidungstexte, gelesen am 22. 12. 2026) wurde zum Salzburger
Bergsportführergesetz (S.BFG, LGBl Nr 24/2011) keine Entscheidung zu § 13 gefunden. Die Treffer zum Wort
„Bergsportführergesetz“ betreffen Tiroler Recht oder andere Fragen. OGH 29. 4. 2003, 4 Ob 82/03t, erging zum früheren
Salzburger Bergführergesetz und wird nicht auf das geltende Gesetz übertragen. Bei Justiz ergibt die Volltextsuche (Rechtssätze und Entscheidungstexte, 23. 12. 2026) nach
‚Bergsportführergesetz‘ keinen Treffer. Kein Rechtssatz in diesem Modul.

## Befunde

Die Sätze folgen großteils unmittelbar aus den Definitionen (ausgewiesen): Sie halten die Modellregel an ihren Grenzen fest und sind
keine Entdeckung.

* **Ein fehlendes Merkmal genügt für `nein` (`sbg_fehlt_merkmal_allgemein`):** Die Voraussetzungen der Z 1 bis 5 und die natürliche Person
  sind notwendig (‚dürfen nur … erteilt werden‘). Fehlt eine feststehend, ist das Ergebnis `nein`, auch wenn die Verlässlichkeit offen
  ist; das gilt für jeden Antrag (Allsatz, nicht nur am Beispiel).
* **Verlässlichkeit nach Abs 3 ist ein Regelfall (`sbg_abs3_ausschluss_allgemein`, `verurteilt_ohne_tilgung_nicht_verlaesslich`):** Eine
  nicht getilgte Verurteilung wegen einer der dort genannten Handlungen macht den Antragsteller nicht verlässlich. Ist die Verurteilung
  getilgt oder unterliegt sie der beschränkten Auskunft, greift der Ausschluss nicht (`tilgung_hebt_ausschluss`).
* **Erteilungsfähig, nicht zugesagt (`erteilungsfaehig`, `bewilligung_ja_nur_wenn`):** `ja` heißt nur, dass die genannten Voraussetzungen
  erfüllt sind und die Bewilligung erteilt werden darf. Eine Pflicht zur Erteilung nennt der Wortlaut in § 13 Abs 1 nicht.
* **Der Katalog des Abs 3 weicht von Vorarlberg ab:** Er nennt die Vermögensdelikte („gegen fremdes Vermögen“), die § 4 Abs 3 des
  Vorarlberger Gesetzes nicht nennt. Nach Abs 3 allein macht eine nicht getilgte und nicht beschränkt auskunftsfähige Verurteilung wegen eines Vermögensdelikts in Salzburg
  nicht verlässlich. In Vorarlberg tritt dieser Ausschluss nur ein, wenn die Tat vorsätzlich und mit mehr als einjähriger Strafdrohung
  bedroht ist; ein anderes Vermögensdelikt kann dort nur über die allgemeine Verlässlichkeit (Wertung) relevant werden. Gewinnsucht als
  solche ist in Salzburg kein Tatbestand des Abs 3.
* **Die Eigenberechtigung ist eine Tatsache der Eingabe:** Der Begriff ist im Gesetz nicht näher bestimmt; das Modell prüft ihn nicht.

## Nicht modelliert

* § 1 (Anwendungsbereich), § 2 (Begriffsbestimmungen); § 33 ist nur zum Inkrafttreten (Abs 4) gelesen.
* Die Z 2 „andere begünstigte Staatsangehörige im Sinn des § 1 Abs 2 BQ-AnerG“: das Modell nimmt die Gleichstellung als Tatsache
  (`Antrag.staatsbuergerschaftOderBegunstigt`) und prüft das Salzburger Berufsqualifikationen-Anerkennungsgesetz nicht.
* Die Nachweise nach § 13 Abs 2, 4 und 5 (ärztliches Zeugnis, Haftpflichtbestätigung, Zeugnis über die Prüfung), die
  Anerkennung fremder Ausbildungen (§ 13 Abs 5 Satz 2) und die Dienstleistungsfreiheit (§ 6).
* Die Canyoningführerbewilligung (§ 3 Z 2) und die Befugnisse nach § 4 und § 5.
* § 14 Abs 1: Die Nachweise nach § 13 Abs 2 bis 4 dürfen nicht älter als drei Monate sein. § 14 Abs 3: Die Bewilligung gilt als erteilt,
  wenn die Landesregierung nicht binnen drei Monaten den Bescheid erlässt; ein `nein` des Modells sagt daher nicht, dass keine
  (fingierte) Bewilligung besteht.
* Der Entzug der Befugnis (Abschnitt 4 nach § 13), das Verzeichnis und die Abzeichen.
* § 32: Abs 2 lässt aufrechte Bergführerbewilligungen aus früherem Recht als Berg- und Schiführerbewilligungen weitergelten, Abs 3 enthält
  Übergangsregeln für Canyoningführer. Das Modell prüft nur neue Anträge. Materialien nicht gelesen.
* Die Verlässlichkeit ist im Modell eine Wertung des Aufrufers (`Antrag.verlaesslichSonst`), soweit Abs 3 nichts Gegenteiliges sagt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 13 Abs 1, 3 Salzburger Bergsportführergesetz | `sbg_fehlt_merkmal_allgemein`, `sbg_abs3_ausschluss_allgemein`, `bewilligung_ja_nur_wenn`, `verurteilt_ohne_tilgung_nicht_verlaesslich`

namespace AustrianLawLean.SbgBSFG.Bergfuehrer

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- Ab diesem Tag gelten §§ 13 Abs 1 und 5 in der verwendeten Fassung LGBl Nr 35/2017 (§ 33 Abs 4: Beginn des Monats nach der Kundmachung vom 12. Juni 2017). -/
def geltungsbeginn : Datum := ⟨2017, 7, 1⟩

/-- Die einzige Stelle, an der der Geltungsbeginn wirkt: Für einen Sachverhalt vor `geltungsbeginn` gibt es keine Antwort. -/
def geltend {α : Type} (tag : Datum) (antwort : α) : Option α :=
  if Datum.le geltungsbeginn tag then some antwort else none

/-- Tatsachen und Wertung eines Antrags auf Bergsportführerbewilligung nach § 13. Jedes Feld ist Pflicht, ohne Voreinstellung. -/
structure Antrag where
  /-- Tag der Entscheidung über den Antrag; vor dem Geltungsbeginn gibt es keine Antwort. -/
  pruefung : Datum
  /-- § 13 Abs 1 (Eingang): Bewilligung nur an natürliche Personen (Tatsache). -/
  natuerlichePerson : Bool
  /-- § 13 Abs 1 Z 1: eigenberechtigt (Tatsache; der Begriff ist im Gesetz nicht näher bestimmt). -/
  eigenberechtigt : Bool
  /-- § 13 Abs 1 Z 2: österreichische Staatsbürgerschaft oder begünstigte Staatsangehörigkeit nach BQ-AnerG (Tatsache). -/
  staatsbuergerschaftOderBegunstigt : Bool
  /-- § 13 Abs 3: rechtskräftig verurteilt wegen einer der dort genannten Handlungen (Tatsache). -/
  verurteiltNachAbs3 : Bool
  /-- § 13 Abs 3: die Verurteilung ist getilgt oder unterliegt der beschränkten Auskunft (Tatsache). -/
  getilgtOderBeschraenkt : Bool
  /-- § 13 Abs 1 Z 3: gesundheitlich geeignet, nachgewiesen nach Abs 2 (Tatsache). -/
  gesundheitlichGeeignet : Bool
  /-- § 13 Abs 1 Z 4: ausreichend haftpflichtversichert, nachgewiesen nach Abs 4 (Tatsache). -/
  haftpflichtVersichert : Bool
  /-- § 13 Abs 1 Z 5: fachliche Befähigung (Tatsache, nachgewiesen nach Abs 5). -/
  fachlichBefaehigt : Bool
  /-- § 13 Abs 1 Z 3, Verlässlichkeit, soweit Abs 3 nichts Gegenteiliges sagt. Wertung des Aufrufers. -/
  verlaesslichSonst : Wertung

/-- § 13 Abs 3: die Verurteilung ist nicht getilgt und nicht beschränkt auskunftsfähig. -/
def abs3Ausschluss (a : Antrag) : Bool :=
  a.verurteiltNachAbs3 && !a.getilgtOderBeschraenkt

/-- Verlässlichkeit nach § 13 Abs 1 Z 3: ein feststehender Ausschluss nach Abs 3 ergibt `nein`, sonst gilt die Wertung. -/
def verlaesslichkeit (a : Antrag) : Wertung :=
  if abs3Ausschluss a then Wertung.nein else a.verlaesslichSonst

/-- Erteilungsfähigkeit nach § 13 Abs 1 (kein Anspruch): `ja` nur, wenn die natürliche Person und Z 1, 2, 3 (gesundheitlich), 4, 5 feststehen und die
    Verlässlichkeit bejaht ist (Lesart: die Voraussetzungen sind notwendig, siehe Befunde). -/
def erteilungsfaehig (a : Antrag) : Option Wertung :=
  geltend a.pruefung <|
    if !a.natuerlichePerson || !a.eigenberechtigt || !a.staatsbuergerschaftOderBegunstigt || !a.gesundheitlichGeeignet
        || !a.haftpflichtVersichert || !a.fachlichBefaehigt then Wertung.nein
    else verlaesslichkeit a

/-- Ein Beispiel-Antrag, bei dem alle Merkmale feststehen und die Verlässlichkeit bejaht ist. -/
def beispielAntrag : Antrag :=
  { pruefung := ⟨2026, 6, 1⟩
    natuerlichePerson := true
    eigenberechtigt := true
    staatsbuergerschaftOderBegunstigt := true
    verurteiltNachAbs3 := false
    getilgtOderBeschraenkt := false
    gesundheitlichGeeignet := true
    haftpflichtVersichert := true
    fachlichBefaehigt := true
    verlaesslichSonst := .ja }

/-- Das Beispiel erreicht den Ausgang `ja`. -/
theorem beispiel_bewilligung_ja : erteilungsfaehig beispielAntrag = some .ja := by rfl

/-- Allsatz: ab dem Geltungsbeginn ist das Ergebnis `nein`, wenn die natürliche Person oder ein Merkmal der Z 1 bis 5 fehlt, auch wenn die
    Verlässlichkeit offen ist. -/
theorem sbg_fehlt_merkmal_allgemein (a : Antrag) (hg : Datum.le geltungsbeginn a.pruefung = true)
    (h : a.natuerlichePerson = false ∨ a.eigenberechtigt = false ∨ a.staatsbuergerschaftOderBegunstigt = false ∨
      a.gesundheitlichGeeignet = false ∨ a.haftpflichtVersichert = false ∨ a.fachlichBefaehigt = false) :
    erteilungsfaehig a = some Wertung.nein := by
  unfold erteilungsfaehig geltend
  rcases h with h | h | h | h | h | h <;> simp [h, hg]

example : erteilungsfaehig { beispielAntrag with eigenberechtigt := false } = some Wertung.nein :=
  sbg_fehlt_merkmal_allgemein _ (by decide) (Or.inr (Or.inl rfl))

/-- Jede Seite einmal: jedes der übrigen Pflichtfelder allein führt zu `nein`. -/
example : erteilungsfaehig { beispielAntrag with natuerlichePerson := false } = some Wertung.nein ∧
    erteilungsfaehig { beispielAntrag with staatsbuergerschaftOderBegunstigt := false } = some Wertung.nein ∧
    erteilungsfaehig { beispielAntrag with gesundheitlichGeeignet := false } = some Wertung.nein ∧
    erteilungsfaehig { beispielAntrag with fachlichBefaehigt := false } = some Wertung.nein := by decide

/-- Allsatz: ab dem Geltungsbeginn bekommt eine Person mit einem Ausschluss nach Abs 3 `nein`. -/
theorem sbg_abs3_ausschluss_allgemein (a : Antrag) (hg : Datum.le geltungsbeginn a.pruefung = true)
    (h : abs3Ausschluss a = true) : erteilungsfaehig a = some Wertung.nein := by
  unfold erteilungsfaehig geltend verlaesslichkeit
  simp [h, hg]

example : erteilungsfaehig { beispielAntrag with verurteiltNachAbs3 := true } = some Wertung.nein :=
  sbg_abs3_ausschluss_allgemein _ (by decide) (by decide)

/-- Verurteilung nach Abs 3 ohne Tilgung macht den Antragsteller nicht verlässlich: die Bewilligung ist `nein`. -/
theorem verurteilt_ohne_tilgung_nicht_verlaesslich :
    erteilungsfaehig { beispielAntrag with verurteiltNachAbs3 := true, verlaesslichSonst := .offen } = some Wertung.nein := by rfl

/-- Die Tilgung oder die beschränkte Auskunft hebt den Ausschluss auf: dann bleibt die Verlässlichkeit offen. -/
theorem tilgung_hebt_ausschluss :
    erteilungsfaehig { beispielAntrag with verurteiltNachAbs3 := true, getilgtOderBeschraenkt := true, verlaesslichSonst := .offen } = some .offen := by rfl

/-- Geltungsbeginn, beide Seiten. -/
theorem sbg_geltungsbeginn_grenze :
    erteilungsfaehig { beispielAntrag with pruefung := ⟨2017, 6, 30⟩ } = none ∧
    erteilungsfaehig { beispielAntrag with pruefung := ⟨2017, 7, 1⟩ } = some .ja := by decide

/-- Erteilung nur, wenn alle Merkmale feststehen (Abs 1 „dürfen nur […] erteilt werden“). -/
theorem bewilligung_ja_nur_wenn (a : Antrag) (h : erteilungsfaehig a = some .ja) :
    Datum.le geltungsbeginn a.pruefung = true ∧ a.natuerlichePerson = true ∧ a.eigenberechtigt = true ∧
      a.staatsbuergerschaftOderBegunstigt = true ∧ a.gesundheitlichGeeignet = true ∧ a.haftpflichtVersichert = true ∧
      a.fachlichBefaehigt = true ∧ abs3Ausschluss a = false := by
  unfold erteilungsfaehig geltend verlaesslichkeit at h
  split at h
  · rename_i hg
    refine ⟨hg, ?_⟩
    injection h with h
    split at h
    · cases h
    · split at h
      · cases h
      · simp_all
  · cases h

example : abs3Ausschluss beispielAntrag = false :=
  (bewilligung_ja_nur_wenn _ beispiel_bewilligung_ja).2.2.2.2.2.2.2

end AustrianLawLean.SbgBSFG.Bergfuehrer
