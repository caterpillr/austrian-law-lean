import AustrianLawLean.Grundlagen.Wertung

/-!
# Kärntner Jagdgesetz 2000: Jagdkarte, Verweigerung und Jagdgastkarte (§§ 37 bis 40 K-JG)

Fassung: RIS, Landesrecht Kärnten, geltende Fassung am 14. Dezember 2026 (Abruf über `ris.py`). Dokumentnummern:
§ 37 (`LKT40020193`), § 38 (`LKT40020194`), § 39 (`LKT40009356`), § 40 (`LKT40020195`).

Zitate (wörtlich, gekürzt mit „[…]“):
* **§ 37 Abs 1:** „Personen, die die für die Jagdausübung erforderliche Verläßlichkeit und die jagdliche Eignung sowie
  ausreichende Kenntnisse des Kärntner Jagdrechtes und des Kärntner Naturschutzrechtes und Grundkenntnisse der Ersten
  Hilfe nachweisen und bei denen kein Ausschließungsgrund nach § 38 vorliegt, ist auf Antrag eine Jagdkarte auszustellen.“
* **§ 37 Abs 4 lit a:** „Eine Person ist keinesfalls als verläßlich anzusehen, wenn sie a) wegen eines Verbrechens gegen
  Leib und Leben oder gegen fremdes Vermögen […] rechtskräftig verurteilt worden ist, solange die Verurteilung nicht
  getilgt ist und nach der Eigenart der strafbaren Handlung und der Persönlichkeit des Verurteilten die Begehung der
  gleichen oder einer ähnlichen Straftat zu befürchten ist;“
* **§ 37 Abs 4 lit b:** „[…] wegen einer Übertretung jagdgesetzlicher Bestimmungen, einer Naturschutzbestimmung oder einer
  Tierschutzbestimmung bestraft worden ist, wenn durch diese Übertretung gegen die Weidgerechtigkeit verstoßen wurde oder
  die Tat sonst in verabscheuungswürdiger Weise begangen wurde, oder des Waffengesetzes […] oder wiederholt wegen anderer
  Übertretungen des Jagdgesetzes […] bestraft worden ist, wenn nach der Eigenart der strafbaren Handlung und nach der
  Persönlichkeit des Bestraften die Begehung der gleichen oder einer ähnlichen Verwaltungsübertretung zu befürchten ist.“
* **§ 38 Abs 1 lit b und c:** Von der Jagdkarte ausgeschlossen sind „b) Minderjährige unter 16 Jahren, c) Minderjährige
  vom vollendeten 16. Lebensjahr bis zum vollendeten 18. Lebensjahr, die ohne Zustimmung ihres gesetzlichen Vertreters um
  die Ausstellung einer Jagdkarte ansuchen“.
* **§ 38 Abs 1 lit d bis j (Auszug):** Erwachsenenvertreter, Mängel, die das sichere Führen eines Jagdgewehrs
  ausschließen, Gefährdung der öffentlichen Sicherheit, Ausschluss aus der Jägerschaft, Entzug oder Verlust der Jagdkarte,
  rechtskräftiges Waffenverbot nach § 12 Waffengesetz 1996, entzogene waffenrechtliche Urkunde nach § 25 Abs 3 Waffengesetz.
* **§ 39:** „Wenn beim Inhaber einer Jagdkarte eine der Voraussetzungen des § 37 nachträglich wegfällt, hat der Bezirksjägermeister die Jagdkarte zu entziehen.“
* **§ 40 Abs 1:** Der Jagdausübungsberechtigte darf Jagdgastkarten ausfolgen „a) an Personen, die eine in einem anderen
  Bundesland mindestens für die Dauer eines Jahres gültige Jagdkarte besitzen, oder b) an Personen, die ihren
  Hauptwohnsitz im Ausland haben und den Besitz einer gültigen ausländischen Jagdkarte oder einer Bescheinigung, die
  gleichartige Rechte vermittelt, nachweisen, wenn sie […] den Abschluß einer ausreichenden Jagdhaftpflichtversicherung
  […] nachweisen.“
* **§ 40 Abs 2:** „Die Jagdgastkarten gelten für das gesamte Landesgebiet, und zwar entweder für die Dauer von drei Tagen
  oder von zwei Wochen, gerechnet vom Tag der Weitergabe an den Jagdgast.“
* **§ 40 Abs 5:** „An die im § 38 bezeichneten Personen dürfen Jagdgastkarten nicht ausgefolgt werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 22. Dezember 2026 beim VwGH (Normen `JagdG Krnt 2000 §37` und `§38`, `JagdG Krnt 1978 §37`, Suchworte
‚Jagdkarte Kärnten‘). Die Trefferlisten sind nicht vollständig ausgewertet. Gelesen:

* VwGH 26. 4. 2011, 2011/03/0067 (RIS `JWR_2011030067_20110426X01`; die Seite nennt keine ECLI): Ist eine waffenrechtliche Urkunde
  nach § 25 Abs 3 WaffG 1996 rechtskräftig entzogen, ist der Ausschließungsgrund des § 38 Abs 1 lit j verwirklicht, ohne eigene
  Prüfung der Verläßlichkeit. Im Modell ist lit j Teil der Tatsache `ausschliessungFakten`.
* VwGH 20. 9. 2022, Ra 2021/03/0157 (ECLI:AT:VWGH:2022:RA2021030157.L01 und L02), zu § 37 Abs 7: Für die Gleichwertigkeit einer
  Ausbildung oder ausländischen Prüfung zählt der heutige Stand. Das Modell nimmt das Ergebnis als Tatsache `eignungUndKenntnisse`.
* VwGH 12. 9. 2006, 2003/03/0035, zu § 37 Abs 7 lit c: Nach Rechtssatz X02 wäre es am Beschwerdeführer gelegen, das verlangte Prüfungszeugnis vorzulegen (ein
  bestätigter Kursbesuch genügt nicht); nach X03 hilft auch eine Tiroler Jagdkarte angesichts der unterschiedlichen Voraussetzungen nicht. Beides ist die Tatsache `eignungUndKenntnisse`.
* VwGH 26. 4. 2011, 2011/03/0067 (Rechtssätze X02, X03): § 39 sieht für die Entziehung keine Befristung vor. Den Bescheiden in den Fällen des § 38 Abs 1 lit i und j
  fehlt eine unmittelbare zeitliche Befristung; zeitliche Grenzen gibt es dennoch (ein neuer Antrag ist nach längerem Wohlverhalten möglich; mehr als fünf Jahre gelten
  in der Regel als wesentliche Änderung). Im Modell ist das Teil der Tatsache `ausschliessungFakten`; die Entziehung ist nicht modelliert.
* VwGH 5. 7. 2000, 2000/03/0154, und VwGH 10. 3. 1982, 81/03/0201 (ECLI:AT:VWGH:1982:1981030201.X05), beide zum Kärntner Jagdgesetz 1978: zur Prüfung eines körperlichen
  oder geistigen Mangels und der Verläßlichkeit; Gesetz der früheren Fassung, das Modell stützt sich nicht darauf.

Landesverwaltungsgericht Kärnten (Normen `JagdG Krnt 2000 §37` und `§38`, vier Entscheidungen, zu §§ 37 und 38 im Volltext durchgesehen):
* LVwG Kärnten 29. 4. 2021, KLVwG-1467/7/2020 (ECLI:AT:LVWGKA:2021:KLVwG.1467.7.2020), zu § 37 Abs 4 lit a nach einer strafgerichtlichen Verurteilung: Der Beurteilung der
  Verläßlichkeit liegt eine Prognose zugrunde, die sich schon auf einen einzigen Vorfall stützen kann. Im Modell ist die Prognose die Wertung `Bewerber.befuerchtet`.

Zur Frage, ob die Prognose des § 37 Abs 4 lit b auch beim Verstoß gegen die Weidgerechtigkeit nötig ist, wurde in diesen Abfragen keine Entscheidung gefunden.

## Befunde

* **Unter 16 keine Karte, egal was sonst gilt (`unter_sechzehn_nein`):** § 38 Abs 1 lit b schließt Minderjährige unter 16
  Jahren aus. Mit Zustimmung ändert das nichts.
* **Zustimmung entscheidet bei 16 und 17 (`sechzehn_zustimmung_grenze`, `siebzehn_achtzehn_grenze`):** Wer 16 oder 17 ist, braucht die Zustimmung des
  gesetzlichen Vertreters (§ 38 Abs 1 lit c). Mit 18 Jahren entfällt die Bedingung.
* **Verurteilung allein entscheidet nichts (`verurteilung_allein_offen`, am Beispiel):** § 37 Abs 4 lit a verlangt eine Verurteilung
  und zusätzlich die Befürchtung weiterer Straftaten. Fehlt die Prognose, bleibt die Karte offen; das Modell
  schließt die Person nicht aus.
* **Befürchtete Wiederholung macht „keinesfalls verläßlich“ (`verurteilung_mit_befuerchtung_nein`):** Mit Verurteilung
  und festgestellter Befürchtung ist die Karte `nein`.
* **Weidgerechtigkeit ohne Prognose genügt (`weidgerechtigkeit_allein_nein`):** Nach dem Wortlaut des § 37 Abs 4
  lit b reicht eine Übertretung, die gegen die Weidgerechtigkeit verstößt oder verabscheuungswürdig begangen wurde,
  ohne die Prognose; die Befürchtung ist nur am Wiederholungsfall genannt. Das ist eine **Lesart** (siehe Annahmen).
* **Gastkarte: zwei Berechtigungswege (`gast_ohne_berechtigung`):** § 40 Abs 1 erlaubt das Ausfolgen an Inhaber einer mindestens ein Jahr gültigen Jagdkarte eines anderen Bundeslandes oder an Personen mit ausländischem Hauptwohnsitz samt Karte und Haftpflicht. Für andere Personen sagt
  der Wortlaut nichts ausdrücklich, das Modell antwortet dort nicht. An Personen nach § 38 (Ausschlussgründe) darf nie ausgefolgt werden (§ 40 Abs 5, `ausschluss_schlaegt_gastkarte`).
* **Zwei offene Lesarten (`weidgerechtigkeit_lesarten`, `haftpflicht_lesarten`):** Ob die Prognose des § 37 Abs 4 lit b auch beim Verstoß gegen die Weidgerechtigkeit nötig ist, und ob die Haftpflicht des § 40 Abs 1 nur bei lit b oder auch bei lit a verlangt ist.
* **Gastkarte: drei Tage oder zwei Wochen:** Kürzeste Geltung ist drei Tage, nicht ein Kalendertag
  wie in Salzburg.

**Annahmen:** Die Tatsachen (Alter, Zustimmung, Jagdprüfung, Erste Hilfe, Ausschlussgründe, Verurteilungen) sind
Pflichtfelder ohne Voreinstellung. Verläßlichkeit, die Gefahr nach § 38 Abs 1 lit f und die Befürchtung der
Wiederholung sind `Wertung`-Parameter. Die Befürchtung (`befuerchtet`) gilt für alle drei Prognosen gleichermaßen
(lit a, lit b Wiederholungsfall, lit b Waffengesetz); diese Bündelung ist eine Annahme.
Die Lesart zu § 37 Abs 4 lit b ist ausdrücklich gewählt: Der Satz „wenn nach der Eigenart … zu befürchten ist“ gilt nur für
den Wiederholungsfall, die Übertretung der Waffengesetze steht mit dem Wiederholungsfall in einer Gruppe (Prognose nötig).
Die andere Lesart steht in `keinesfallsNichtVerlaesslichEng`; sie ändert das Ergebnis bei `weidgerechtigkeit_allein_nein`.

## Nicht modelliert

* § 37 Abs 2 bis 3 (Zuständigkeit, Ausstellungsarten, Ausländer nach § 18 Abs 2), § 37 Abs 6 (Jagdprüfung im Einzelnen, nur
  als Tatsache `eignungUndKenntnisse`), § 38 Abs 2 (eidesstattliche Erklärung) und Abs 3 (Zuständigkeit).
* § 37 Abs 7 (gleichgestellte Ausbildungen und Prüfungen): Der Aufrufer stellt fest, ob einer der Fälle vorliegt, und gibt ihn in `eignungUndKenntnisse`
  ein. § 37 Abs 5a (Nachweis auch für den Staat des Hauptwohnsitzes), Abs 8 (Beizjagd), Abs 9 und 10 (Zulassung zur Prüfung, Verordnung).
* § 38a (Gültigkeit der Karte nur mit Beitragsnachweis), § 38b und § 40a (Beiträge und deren Höhe), § 39 Satz 2 und 3 (Beitrag, Vorlage).
* § 38 Abs 1 lit a (allgemeiner Verweis auf die Voraussetzungen des § 37 Abs 1), weil er in `verlaesslich` und den
  Tatsachen steckt.
* Welche Verurteilungen § 37 Abs 4 lit a meint, prüft das Modell nicht (Feld `litA` als Tatsache): Verbrechen gegen Leib und Leben oder gegen fremdes Vermögen und nach dem Suchtmittelgesetz (oder vergleichbarem ausländischem Recht), Vergehen gegen Leib und Leben durch unvorsichtige Handhabung von Schußwaffen, Munition
  oder Explosivstoffen, Eingriff und schwerer Eingriff in fremdes Jagd- oder Fischereirecht, Gewaltanwendung als Wilderer und sonstige Vergehen gegen fremdes Vermögen; jeweils nur, solange die Verurteilung nicht getilgt ist und die Begehung einer gleichen oder ähnlichen Straftat zu befürchten ist (`befuerchtet`).
* § 37 Abs 4 lit b setzt eine Bestrafung wegen einer Verwaltungsübertretung voraus (`litBSchwer`, `litBWaffen`, `litBWiederholt`), nicht eine gerichtliche Verurteilung.
* Die Gastkarte, die Entziehung und die Zeiträume des § 38 Abs 1 lit g und h („auf die Dauer des Ausschlusses“, „für die ausgesprochene Dauer“): Die Dauer stellt der Aufrufer fest.
* Übergangsrecht (Anlage 1): Vor dem Inkrafttreten des Kärntner Jagdgesetzes 1978 ausgestellte Jagdkarten gelten bis zu ihrem Ablauf weiter, und nach § 37 K-JG in einer früheren Fassung ausgestellte gelten als Jagdkarten der neuen Fassung; das Modell beurteilt nur neue Anträge.
  Das Absehen von der Jagdprüfung (Art. I zu § 101 Abs 3) ist nur als Tatsache `pruefungAbzusehen` eingegeben; seine Voraussetzungen und der
  Zehnjahreszeitraum werden nicht geprüft.
* § 36 Abs 3: Die Karte Minderjähriger berechtigt nur zum Jagen in Begleitung und nicht zur Teilnahme an Treib- und Riegeljagden. Beim Gast setzt
  das Modell die Tatsache `ausgeschlossenNach38` voraus und prüft die Gründe des § 38 (auch lit a) nicht.
* Die Tilgung der Verwaltungsstrafen nach § 37 Abs 4 lit b stellt der Aufrufer fest.
* § 40 Abs 4 und 6 bis 8 (Verzeichnis, Verbot durch den Bezirksjägermeister), § 40a (Beitrag). Die Ausschlussregel des
  § 40 Abs 5 ist modelliert.

**Geltung:** §§ 37, 38 und 40 gelten in dieser Fassung seit 18. März 2025 (§ 39 seit 1. Jänner 2014); für Sachverhalte davor ist keine Aussage gemeint (die Funktionen nehmen kein Datum).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 37 bis 40 K-JG 2000 | `unter_sechzehn_nein`, `verurteilung_allein_offen`, `weidgerechtigkeit_lesarten`, `haftpflicht_lesarten`, `ausschluss_schlaegt_gastkarte`

namespace AustrianLawLean.KtnJG.Jagdkarte

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Die Tatsachen über den Bewerber um eine Jagdkarte in Kärnten. Jedes Feld ist Pflicht (keine Voreinstellung). -/
structure Bewerber where
  /-- Vollendete Lebensjahre (§ 38 Abs 1 lit b und c). -/
  lebensjahre : Nat
  /-- Zustimmung des gesetzlichen Vertreters liegt vor, wenn er 16 oder 17 Jahre alt ist (§ 38 Abs 1 lit c). -/
  zustimmungGesetzlicherVertreter : Bool
  /-- Jagdliche Eignung und Kenntnisse des Kärntner Jagd- und Naturschutzrechts nachgewiesen: durch die Jagdprüfung (§ 37 Abs 1 und 6)
      oder eine gleichgestellte Ausbildung oder Prüfung (§ 37 Abs 7). -/
  eignungUndKenntnisse : Bool
  /-- Von der Jagdprüfung ist abzusehen (Übergangsrecht Art. I zu § 101 Abs 3: in den letzten zehn Jahren vor dem
      Inkrafttreten des Kärntner Jagdgesetzes 1978 eine in Kärnten gültige Jahresjagdkarte nach § 35 Abs 1 lit c zweiter Satz Jagdgesetz 1961 besessen). Das
      Merkmal stellt der Aufrufer fest. -/
  pruefungAbzusehen : Bool
  /-- Grundkenntnisse der Ersten Hilfe (§ 37 Abs 1). -/
  ersteHilfe : Bool
  /-- Ein Ausschließungsgrund nach § 38 Abs 1 lit d, e, g bis j liegt vor (Tatsache, vom Aufrufer festgestellt); lit f
      steht in `gefahrOeffentlicheSicherheit`. -/
  ausschliessungFakten : Bool
  /-- Rechtskräftig verurteilt nach § 37 Abs 4 lit a, Strafe nicht getilgt. -/
  litA : Bool
  /-- Gefahr für die öffentliche Sicherheit durch das bisherige Verhalten (§ 38 Abs 1 lit f): eine Wertung. -/
  gefahrOeffentlicheSicherheit : Wertung
  /-- Bestraft nach dem Waffengesetz (§ 37 Abs 4 lit b, Waffengesetz-Fall); Lesart: in der Prognosegruppe. -/
  litBWaffen : Bool
  /-- Bestraft nach § 37 Abs 4 lit b wegen Verstoßes gegen die Weidgerechtigkeit oder verabscheuungswürdig. -/
  litBSchwer : Bool
  /-- Wiederholt bestraft wegen anderer Übertretungen nach § 37 Abs 4 lit b zweiter Fall. -/
  litBWiederholt : Bool
  /-- Die Begehung ähnlicher Taten ist zu befürchten (§ 37 Abs 4 lit a und lit b Wiederholungsfall): eine Wertung. -/
  befuerchtet : Wertung
  /-- Verläßlichkeit im Übrigen (§ 37 Abs 1): eine Wertung. -/
  verlaesslich : Wertung
  deriving Repr

/-- Die Alterstatsache (§ 38 Abs 1 lit b und c): unter 16 nie, 16 und 17 nur mit Zustimmung, ab 18 ohne. -/
def altersOk (b : Bewerber) : Bool :=
  18 ≤ b.lebensjahre || (16 ≤ b.lebensjahre && b.zustimmungGesetzlicherVertreter)

/-- § 37 Abs 4: `ja` heißt „keinesfalls als verläßlich anzusehen“. Die Befürchtung gehört zu lit a, zum Wiederholungsfall
    von lit b und (Lesart) zum Waffengesetz-Fall; die Weidgerechtigkeit (lit b, erster Fall) allein genügt. -/
def keinesfallsNichtVerlaesslich (b : Bewerber) : Wertung :=
  oder (und (ofBool b.litA) b.befuerchtet)
    (oder (ofBool b.litBSchwer) (und (ofBool (b.litBWiederholt || b.litBWaffen)) b.befuerchtet))

/-- § 37 Abs 1 und 4 sowie § 38 Abs 1 lit f: Verläßlichkeit. Eine feststehende Unverläßlichkeit schlägt die offenen
    Wertungen, nicht umgekehrt. -/
def verlaesslichW (b : Bewerber) : Wertung :=
  und (nicht (keinesfallsNichtVerlaesslich b)) (und b.verlaesslich (nicht b.gefahrOeffentlicheSicherheit))

/-- § 37 Abs 1 und § 38 Abs 1: Die Jagdkarte ist auf Antrag auszustellen (`ja`), nicht auszustellen (`nein`) oder offen. -/
def jagdkarte (b : Bewerber) : Wertung :=
  und (ofBool (altersOk b && (b.eignungUndKenntnisse || b.pruefungAbzusehen) && b.ersteHilfe && !b.ausschliessungFakten)) (verlaesslichW b)

/-- Musterbewerber: alle Tatsachen erfüllt, keine Verurteilung, Prognosen wie angegeben. -/
def beispielBewerber (lebensjahre : Nat) (zustimmung : Bool) (verlaesslich : Wertung) : Bewerber where
  lebensjahre := lebensjahre
  zustimmungGesetzlicherVertreter := zustimmung
  eignungUndKenntnisse := true
  pruefungAbzusehen := false
  ersteHilfe := true
  ausschliessungFakten := false
  litA := false
  gefahrOeffentlicheSicherheit := nein
  litBSchwer := false
  litBWaffen := false
  litBWiederholt := false
  befuerchtet := nein
  verlaesslich := verlaesslich

/-- § 38 Abs 1 lit b: Unter 16 scheidet die Karte aus, auch mit Zustimmung. -/
theorem unter_sechzehn_nein (b : Bewerber) (h : b.lebensjahre < 16) : jagdkarte b = nein := by
  unfold jagdkarte altersOk
  have h18 : ¬ (18 ≤ b.lebensjahre) := by omega
  have h16 : ¬ (16 ≤ b.lebensjahre) := by omega
  simp [h18, h16, ofBool, und]

example := unter_sechzehn_nein (beispielBewerber 15 true ja) (by decide)

/-- § 38 Abs 1 lit c: Mit 16 ohne Zustimmung nein, mit Zustimmung ja. -/
theorem sechzehn_zustimmung_grenze :
    jagdkarte (beispielBewerber 16 false ja) = nein ∧ jagdkarte (beispielBewerber 16 true ja) = ja := by
  decide

/-- § 38 Abs 1 lit c: Mit 17 ohne Zustimmung nein; mit 18 ohne Zustimmung ja (Grenze bei der Vollendung des 18. Jahres). -/
theorem siebzehn_achtzehn_grenze :
    jagdkarte (beispielBewerber 17 false ja) = nein ∧ jagdkarte (beispielBewerber 18 false ja) = ja := by
  decide

/-- § 37 Abs 4 lit a: Eine Verurteilung allein entscheidet nicht, solange die Befürchtung offen ist. -/
theorem verurteilung_allein_offen :
    jagdkarte { beispielBewerber 30 false ja with litA := true, befuerchtet := offen } = offen := by
  decide

/-- § 37 Abs 4 lit a: Verurteilung mit festgestellter Befürchtung: nicht verläßlich, also nein. -/
theorem verurteilung_mit_befuerchtung_nein :
    jagdkarte { beispielBewerber 30 false ja with litA := true, befuerchtet := ja } = nein := by
  decide

/-- § 37 Abs 4 lit b erster Fall: Verstoß gegen die Weidgerechtigkeit allein macht nicht verläßlich (Lesart). -/
theorem weidgerechtigkeit_allein_nein :
    jagdkarte { beispielBewerber 30 false ja with litBSchwer := true } = nein := by
  decide

/-- Ohne jede Verurteilung und mit offener Verläßlichkeit bleibt die Karte offen. -/
theorem offene_verlaesslichkeit_offen :
    jagdkarte (beispielBewerber 30 false offen) = offen := by
  decide

/-- Übergangsrecht Art. I zu § 101 Abs 3: Ist von der Jagdprüfung abzusehen, scheitert die Karte nicht an ihr; ohne diesen
    Fall und ohne Nachweis der Eignung (Prüfung oder § 37 Abs 7) ist sie zu verweigern. -/
theorem pruefung_abzusehen :
    jagdkarte { beispielBewerber 75 false ja with eignungUndKenntnisse := false, pruefungAbzusehen := true } = ja ∧
    jagdkarte { beispielBewerber 75 false ja with eignungUndKenntnisse := false } = nein := by
  decide

/-! ## Entziehung (§ 39) -/

/-- § 39: Ist die Jagdkarte zu entziehen, weil eine Voraussetzung des § 37 nachträglich weggefallen ist? § 37 Abs 1 verlangt auch, dass kein Ausschließungsgrund nach § 38 vorliegt; entzogen wird also, wo dieselben Tatsachen heute keine Karte trügen. -/
def entziehungGeboten (b : Bewerber) : Wertung := nicht (jagdkarte b)

/-- Beispiel: Ein nachträglich festgestellter Ausschließungsgrund oder eine Verurteilung mit Befürchtung führt zum Entzug; die Verurteilung allein, mit offener Prognose, lässt den Entzug offen; ohne beides bleibt die Karte. -/
theorem entziehung_beispiele :
    entziehungGeboten { beispielBewerber 30 false ja with ausschliessungFakten := true } = ja ∧
    entziehungGeboten { beispielBewerber 30 false ja with litA := true, befuerchtet := ja } = ja ∧
    entziehungGeboten { beispielBewerber 30 false ja with litA := true, befuerchtet := offen } = offen ∧
    entziehungGeboten (beispielBewerber 30 false ja) = nein := by
  decide

/-! ## Jagdgastkarte (§ 40) -/

/-- Die Tatsachen über den Gast (§ 40 Abs 1 und 5). Jedes Feld ist Pflicht. -/
structure Gast where
  /-- Eine Person nach § 38 (Ausschlussgründe): an sie darf keine Gastkarte ausgefolgt werden (§ 40 Abs 5). -/
  ausgeschlossenNach38 : Bool
  /-- Jagdkarte aus einem anderen Bundesland, mindestens ein Jahr gültig (§ 40 Abs 1 lit a). -/
  anderesBundeslandJahreskarte : Bool
  /-- Hauptwohnsitz im Ausland, gültige ausländische Jagdkarte und Haftpflicht nachgewiesen (§ 40 Abs 1 lit b). -/
  auslandKarteUndHaftpflicht : Bool
  deriving Repr

/-- § 40 Abs 1 und 5: Darf der Jagdausübungsberechtigte eine Gastkarte ausfolgen? `some false` für Personen nach § 38 (Abs 5: „dürfen … nicht“); `some true`, wenn einer der beiden Wege des Abs 1 gilt („darf … ausfolgen“); `none` sonst, weil Abs 1 eine Befugnis gibt und
    den Fall ohne beide Wege nicht ausdrücklich verbietet. -/
def gastberechtigt (g : Gast) : Option Bool :=
  if g.ausgeschlossenNach38 then some false
  else if g.anderesBundeslandJahreskarte || g.auslandKarteUndHaftpflicht then some true else none

/-- § 40 Abs 2: Geltung für drei Tage oder für zwei Wochen, im ganzen Landesgebiet. -/
inductive Geltung where
  /-- Drei Tage. -/
  | dreiTage
  /-- Zwei Wochen. -/
  | zweiWochen
  deriving DecidableEq, Repr

/-- Anzahl der Tage der Geltung. -/
def Geltung.tage : Geltung → Nat
  | .dreiTage => 3
  | .zweiWochen => 14

/-- § 40 Abs 1: Ohne beide Wege und ohne Ausschluss sagt das Modell nichts. -/
theorem gast_ohne_berechtigung (g : Gast) (h0 : g.ausgeschlossenNach38 = false) (h1 : g.anderesBundeslandJahreskarte = false)
    (h2 : g.auslandKarteUndHaftpflicht = false) : gastberechtigt g = none := by
  simp [gastberechtigt, h0, h1, h2]

example := gast_ohne_berechtigung ⟨false, false, false⟩ rfl rfl rfl

/-- § 40 Abs 5: Wer nach § 38 ausgeschlossen ist, bekommt keine Gastkarte, auch mit einem der beiden Wege nach Abs 1. -/
theorem ausschluss_schlaegt_gastkarte (g : Gast) (h : g.ausgeschlossenNach38 = true) :
    gastberechtigt g = some false := by
  simp [gastberechtigt, h]

example := ausschluss_schlaegt_gastkarte ⟨true, true, false⟩ rfl

/-- § 40 Abs 2 (ausgewiesen, entfaltet die Definition): Die beiden Geltungen zählen drei und vierzehn Tage. -/
theorem geltung_tage_ktn : Geltung.dreiTage.tage = 3 ∧ Geltung.zweiWochen.tage = 14 := by decide

/-- Beispiele für beide Wege: der Landesweg und der Auslandsweg. -/
theorem gast_beispiele :
    gastberechtigt ⟨false, true, false⟩ = some true ∧ gastberechtigt ⟨false, false, true⟩ = some true ∧
    gastberechtigt ⟨false, false, false⟩ = none ∧ gastberechtigt ⟨true, true, true⟩ = some false := by
  decide

/-! ## Andere Lesarten -/

/-- Andere Lesart des § 37 Abs 4 lit b: Die Prognose („wenn … zu befürchten ist“) gilt auch für den Verstoß gegen die Weidgerechtigkeit. -/
def keinesfallsNichtVerlaesslichEng (b : Bewerber) : Wertung :=
  oder (und (ofBool b.litA) b.befuerchtet) (und (ofBool (b.litBSchwer || b.litBWiederholt || b.litBWaffen)) b.befuerchtet)

/-- Dritte Lesart des § 37 Abs 4 lit b: Auch die Bestrafung nach dem Waffengesetz genügt ohne Prognose. -/
def keinesfallsNichtVerlaesslichWaffenOhnePrognose (b : Bewerber) : Wertung :=
  oder (und (ofBool b.litA) b.befuerchtet) (oder (ofBool (b.litBSchwer || b.litBWaffen)) (und (ofBool b.litBWiederholt) b.befuerchtet))

/-- Sie trennt sich vom Modell bei einer Bestrafung nach dem Waffengesetz ohne Befürchtung. -/
theorem waffengesetz_lesarten :
    keinesfallsNichtVerlaesslich { beispielBewerber 30 false ja with litBWaffen := true } = nein ∧
    keinesfallsNichtVerlaesslichWaffenOhnePrognose { beispielBewerber 30 false ja with litBWaffen := true } = ja := by
  decide

/-- Die zwei Lesarten trennen sich bei einem Verstoß gegen die Weidgerechtigkeit ohne Befürchtung. -/
theorem weidgerechtigkeit_lesarten :
    keinesfallsNichtVerlaesslich { beispielBewerber 30 false ja with litBSchwer := true } = ja ∧
    keinesfallsNichtVerlaesslichEng { beispielBewerber 30 false ja with litBSchwer := true } = nein := by
  decide

/-- Andere Lesart des § 40 Abs 1: Der Nebensatz „wenn sie … Jagdhaftpflichtversicherung … nachweisen“ gilt auch für lit a (im Text steht er nach lit b). -/
def gastberechtigtHaftpflichtFuerBeide (bundesland ausland haftpflicht : Bool) : Bool := (bundesland || ausland) && haftpflicht

/-- Ohne Haftpflichtversicherung trennen sich die Lesarten beim Gast aus einem anderen Bundesland: Das Modell (Lesart nur lit b) erlaubt, die andere nicht. -/
theorem haftpflicht_lesarten :
    gastberechtigt ⟨false, true, false⟩ = some true ∧ gastberechtigtHaftpflichtFuerBeide true false false = false := by
  decide

/-- Wiederholte Verstöße allein schaden nur mit der Befürchtung. -/
theorem wiederholte_weidgerechtigkeit :
    keinesfallsNichtVerlaesslich { beispielBewerber 30 false ja with litBWiederholt := true, befuerchtet := ja } = ja ∧
    keinesfallsNichtVerlaesslich { beispielBewerber 30 false ja with litBWiederholt := true } = nein := by
  refine ⟨?_, ?_⟩ <;> decide

end AustrianLawLean.KtnJG.Jagdkarte
