import AustrianLawLean.Grundlagen.Wertung

/-!
# Salzburger Bergsportführergesetz: Voraussetzungen der Bewilligung (§ 13 Abs 1, 3)

Fassung: RIS, Landesrecht Salzburg, Gesetzesnummer 20000715, Fassung vom 22. Dezember 2026 (Abruf). Dokumentnummer des § 13:
`LSB40019490`. Die Bewilligung gilt für die Bergsportführerbewilligungen nach § 3 Z 1; andere Befugnisse sind nicht geprüft.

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

* **Ein fehlendes Merkmal genügt für `nein` (`fehlt_merkmal_allgemein`):** Die Voraussetzungen der Z 1 bis 5 und die natürliche Person
  sind notwendig (`dürfen nur … erteilt werden`). Fehlt eine feststehend, ist die Bewilligung `nein`, auch wenn die Verlässlichkeit offen
  ist; das gilt für jeden Antrag (Allsatz, nicht nur am Beispiel).
* **Verlässlichkeit nach Abs 3 ist ein Regelfall (`abs3_ausschluss_allgemein`, `verurteilt_ohne_tilgung_nicht_verlaesslich`):** Eine
  nicht getilgte Verurteilung wegen einer der dort genannten Handlungen macht den Antragsteller nicht verlässlich. Ist die Verurteilung
  getilgt oder unterliegt sie der beschränkten Auskunft, greift der Ausschluss nicht (`tilgung_hebt_ausschluss`).
* **Notwendig, nicht hinreichend (Lesart, `bewilligung_ja_nur_wenn`):** Der Wortlaut nennt die Voraussetzungen, aber keine Pflicht zur
  Erteilung. Das Modell gibt bei Erfüllung aller Merkmale die Verlässlichkeits-Wertung zurück; ob die Bewilligung dann zu erteilen ist,
  sagt der Wortlaut nicht. Das ist eine Lesart, kein Befund.
* **Der Katalog des Abs 3 weicht von Vorarlberg ab:** Er nennt die Vermögensdelikte („gegen fremdes Vermögen“), die § 4 Abs 3 des
  Vorarlberger Gesetzes nicht nennt. Nach Abs 3 allein macht eine nicht getilgte Verurteilung wegen eines Vermögensdelikts in Salzburg
  nicht verlässlich. In Vorarlberg tritt dieser Ausschluss nur ein, wenn die Tat vorsätzlich und mit mehr als einjähriger Strafdrohung
  bedroht ist; ein anderes Vermögensdelikt kann dort nur über die allgemeine Verlässlichkeit (Wertung) relevant werden. Gewinnsucht als
  solche ist in Salzburg kein Tatbestand des Abs 3.
* **Das Alter ist eine Tatsache, kein Datum:** `eigenberechtigt` ist ein Bool der Eingabe. Der Begriff der Eigenberechtigung ist im
  Gesetz nicht näher bestimmt; das Modell prüft ihn nicht.

## Nicht modelliert

* Die Z 2 „andere begünstigte Staatsangehörige im Sinn des § 1 Abs 2 BQ-AnerG“: das Modell nimmt die Gleichstellung als Tatsache
  (`Antrag.staatsbuergerschaftOderBegunstigt`) und prüft das Salzburger Berufsqualifikationen-Anerkennungsgesetz nicht.
* Die Nachweise nach § 13 Abs 2, 4 und 5 (ärztliches Zeugnis, Haftpflichtbestätigung, Zeugnis über die Prüfung), die
  Anerkennung fremder Ausbildungen (§ 13 Abs 5 Satz 2) und die Dienstleistungsfreiheit (§ 6).
* Die Bewilligungen nach § 3 Z 2 und Z 3 und die Befugnisse nach § 4 und § 5 (andere Gruppen von Bergsportführern).
* Der Entzug der Befugnis (Abschnitt 4 nach § 13), das Verzeichnis und die Abzeichen.
* Die Übergangsbestimmungen (Abschnitt 6 und Schlussbestimmungen) und Materialien: nicht gelesen.
* Die Verlässlichkeit ist im Modell eine Wertung des Aufrufers (`Antrag.verlaesslichSonst`), soweit Abs 3 nichts Gegenteiliges sagt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 13 Abs 1, 3 Salzburger Bergsportführergesetz | `fehlt_merkmal_allgemein`, `abs3_ausschluss_allgemein`, `bewilligung_ja_nur_wenn`, `verurteilt_ohne_tilgung_nicht_verlaesslich`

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

/-- Bewilligung nach § 13 Abs 1: `ja` nur, wenn die natürliche Person und Z 1, 2, 3 (gesundheitlich), 4, 5 feststehen und die
    Verlässlichkeit bejaht ist (Lesart: die Voraussetzungen sind notwendig, siehe Befunde). -/
def bewilligung (a : Antrag) : Wertung :=
  if !a.natuerlichePerson || !a.eigenberechtigt || !a.staatsbuergerschaftOderBegunstigt || !a.gesundheitlichGeeignet
      || !a.haftpflichtVersichert || !a.fachlichBefaehigt || abs3Ausschluss a then Wertung.nein
  else a.verlaesslichSonst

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
theorem beispiel_bewilligung_ja : bewilligung beispielAntrag = .ja := by rfl

/-- Allsatz: fehlt ein Merkmal der Z 1 bis 5 oder die natürliche Person, ist die Bewilligung `nein`, auch wenn die Verlässlichkeit offen
    ist. Gilt für jeden Antrag, hier für die fehlende Haftpflichtversicherung als Beispiel gezeigt. -/
theorem fehlt_merkmal_allgemein (a : Antrag) (h : a.haftpflichtVersichert = false) : bewilligung a = Wertung.nein := by
  unfold bewilligung
  simp [h]

/-- Allsatz: eine Person mit einem Ausschluss nach Abs 3 bekommt `nein`, für jeden Antrag. -/
theorem abs3_ausschluss_allgemein (a : Antrag) (h : abs3Ausschluss a = true) : bewilligung a = Wertung.nein := by
  unfold bewilligung
  simp [h]

/-- Verurteilung nach Abs 3 ohne Tilgung macht den Antragsteller nicht verlässlich: die Bewilligung ist `nein`. -/
theorem verurteilt_ohne_tilgung_nicht_verlaesslich :
    bewilligung { beispielAntrag with verurteiltNachAbs3 := true, verlaesslichSonst := .offen } = Wertung.nein := by rfl

/-- Die Tilgung oder die beschränkte Auskunft hebt den Ausschluss auf: dann bleibt die Verlässlichkeit offen. -/
theorem tilgung_hebt_ausschluss :
    bewilligung { beispielAntrag with verurteiltNachAbs3 := true, getilgtOderBeschraenkt := true, verlaesslichSonst := .offen } = .offen := by rfl

/-- Erteilung nur, wenn alle Merkmale feststehen (Abs 1 „dürfen nur … erteilt werden“). -/
theorem bewilligung_ja_nur_wenn (a : Antrag) (h : bewilligung a = .ja) :
    a.natuerlichePerson = true ∧ a.eigenberechtigt = true ∧ a.staatsbuergerschaftOderBegunstigt = true ∧
      a.gesundheitlichGeeignet = true ∧ a.haftpflichtVersichert = true ∧ a.fachlichBefaehigt = true ∧
      abs3Ausschluss a = false := by
  unfold bewilligung at h
  split at h
  · cases h
  · simp_all

end AustrianLawLean.SbgBSFG.Bergfuehrer
