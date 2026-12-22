import AustrianLawLean.Grundlagen.Wertung

/-!
# Salzburger Bergsportführergesetz: Voraussetzungen der Bewilligung (§ 13 Abs 1, 3)

Fassung: RIS, Landesrecht Salzburg, Gesetzesnummer 20000715, Fassung vom 22. Dezember 2026 (Abruf). Dokumentnummer des § 13:
`LSB40019490`. Geprüft ist nur die Bewilligung nach § 3 Z 1 (Berg- und Schiführer); die Canyoningführerbewilligung (Z 2) und andere Befugnisse sind
nicht geprüft.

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
Salzburger Bergführergesetz und wird nicht auf das geltende Gesetz übertragen. Bei Justiz wurde nach dem Wort
‚Bergsportführergesetz‘ nicht gesucht. Kein Rechtssatz in diesem Modul.

## Befunde

Die Sätze folgen großteils unmittelbar aus den Definitionen (ausgewiesen): Sie halten die Modellregel an ihren Grenzen fest und sind
keine Entdeckung.

* **Ein fehlendes Merkmal genügt für `nein` (`fehlt_merkmal_allgemein`):** Die Voraussetzungen der Z 1 bis 5 und die natürliche Person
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
* **Das Alter ist eine Tatsache, kein Datum:** `eigenberechtigt` ist ein Bool der Eingabe. Der Begriff der Eigenberechtigung ist im
  Gesetz nicht näher bestimmt; das Modell prüft ihn nicht.

## Nicht modelliert

* § 1 (Anwendungsbereich), § 2 (Begriffsbestimmungen) und § 33 (Übergangsbestimmungen zu Novellen, nicht gelesen).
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

-- Modultabelle: § 13 Abs 1, 3 Salzburger Bergsportführergesetz | `fehlt_merkmal_allgemein`, `sbg_abs3_ausschluss_allgemein`, `bewilligung_ja_nur_wenn`, `verurteilt_ohne_tilgung_nicht_verlaesslich`

namespace AustrianLawLean.SbgBSFG.Bergfuehrer

open AustrianLawLean.Grundlagen.Wertung

/-- Tatsachen und Wertung eines Antrags auf Bergsportführerbewilligung nach § 13. Jedes Feld ist Pflicht, ohne Voreinstellung. -/
structure Antrag where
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
def erteilungsfaehig (a : Antrag) : Wertung :=
  if !a.natuerlichePerson || !a.eigenberechtigt || !a.staatsbuergerschaftOderBegunstigt || !a.gesundheitlichGeeignet
      || !a.haftpflichtVersichert || !a.fachlichBefaehigt then Wertung.nein
  else verlaesslichkeit a

/-- Ein Beispiel-Antrag, bei dem alle Merkmale feststehen und die Verlässlichkeit bejaht ist. -/
def beispielAntrag : Antrag :=
  { natuerlichePerson := true
    eigenberechtigt := true
    staatsbuergerschaftOderBegunstigt := true
    verurteiltNachAbs3 := false
    getilgtOderBeschraenkt := false
    gesundheitlichGeeignet := true
    haftpflichtVersichert := true
    fachlichBefaehigt := true
    verlaesslichSonst := .ja }

/-- Das Beispiel erreicht den Ausgang `ja`. -/
theorem beispiel_bewilligung_ja : erteilungsfaehig beispielAntrag = .ja := by rfl

/-- Allsatz: fehlt die natürliche Person oder ein Merkmal der Z 1 bis 5, ist das Ergebnis `nein`, auch wenn die Verlässlichkeit offen
    ist. Gilt für jeden Antrag. -/
theorem fehlt_merkmal_allgemein (a : Antrag)
    (h : a.natuerlichePerson = false ∨ a.eigenberechtigt = false ∨ a.staatsbuergerschaftOderBegunstigt = false ∨
      a.gesundheitlichGeeignet = false ∨ a.haftpflichtVersichert = false ∨ a.fachlichBefaehigt = false) :
    erteilungsfaehig a = Wertung.nein := by
  unfold erteilungsfaehig
  rcases h with h | h | h | h | h | h <;> simp [h]

example : erteilungsfaehig { beispielAntrag with eigenberechtigt := false } = Wertung.nein :=
  fehlt_merkmal_allgemein _ (Or.inr (Or.inl rfl))

/-- Jede Seite einmal: jedes der übrigen Pflichtfelder allein führt zu `nein`. -/
example : erteilungsfaehig { beispielAntrag with natuerlichePerson := false } = Wertung.nein ∧
    erteilungsfaehig { beispielAntrag with staatsbuergerschaftOderBegunstigt := false } = Wertung.nein ∧
    erteilungsfaehig { beispielAntrag with gesundheitlichGeeignet := false } = Wertung.nein ∧
    erteilungsfaehig { beispielAntrag with fachlichBefaehigt := false } = Wertung.nein := by decide

/-- Allsatz: eine Person mit einem Ausschluss nach Abs 3 bekommt `nein`, für jeden Antrag. -/
theorem sbg_abs3_ausschluss_allgemein (a : Antrag) (h : abs3Ausschluss a = true) : erteilungsfaehig a = Wertung.nein := by
  unfold erteilungsfaehig verlaesslichkeit
  simp [h]

example : erteilungsfaehig { beispielAntrag with verurteiltNachAbs3 := true } = Wertung.nein :=
  sbg_abs3_ausschluss_allgemein _ (by decide)

/-- Verurteilung nach Abs 3 ohne Tilgung macht den Antragsteller nicht verlässlich: die Bewilligung ist `nein`. -/
theorem verurteilt_ohne_tilgung_nicht_verlaesslich :
    erteilungsfaehig { beispielAntrag with verurteiltNachAbs3 := true, verlaesslichSonst := .offen } = Wertung.nein := by rfl

/-- Die Tilgung oder die beschränkte Auskunft hebt den Ausschluss auf: dann bleibt die Verlässlichkeit offen. -/
theorem tilgung_hebt_ausschluss :
    erteilungsfaehig { beispielAntrag with verurteiltNachAbs3 := true, getilgtOderBeschraenkt := true, verlaesslichSonst := .offen } = .offen := by rfl

/-- Erteilung nur, wenn alle Merkmale feststehen (Abs 1 „dürfen nur … erteilt werden“). -/
theorem bewilligung_ja_nur_wenn (a : Antrag) (h : erteilungsfaehig a = .ja) :
    a.natuerlichePerson = true ∧ a.eigenberechtigt = true ∧ a.staatsbuergerschaftOderBegunstigt = true ∧
      a.gesundheitlichGeeignet = true ∧ a.haftpflichtVersichert = true ∧ a.fachlichBefaehigt = true ∧
      abs3Ausschluss a = false := by
  unfold erteilungsfaehig verlaesslichkeit at h
  split at h
  · cases h
  · split at h
    · cases h
    · simp_all

example : abs3Ausschluss beispielAntrag = false :=
  (bewilligung_ja_nur_wenn _ beispiel_bewilligung_ja).2.2.2.2.2.2

end AustrianLawLean.SbgBSFG.Bergfuehrer
