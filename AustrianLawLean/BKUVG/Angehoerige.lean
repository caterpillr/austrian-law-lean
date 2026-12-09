import AustrianLawLean.BKUVG.Beitraege

/-!
# Beamten-Kranken- und Unfallversicherung: Mitversicherte Angehörige und Zusatzbeitrag (§ 56, § 20b B-KUVG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Beamten-Kranken- und Unfallversicherungsgesetz (B-KUVG):
§ 56 (`NOR40275120`), § 20b (`NOR40275116`). Eine kundgemachte künftige Fassung gibt es nicht (Fassungen vom 2. Jänner 2027 und 1. Jänner 2030 abgefragt).

Zitate:
* **§ 56 Abs 1 Satz 1:** „Angehörige haben Anspruch auf die Leistungen, wenn sie ihren gewöhnlichen Aufenthalt im Inland haben und weder nach den Vorschriften dieses Bundesgesetzes noch nach anderer gesetzlicher
  Vorschrift krankenversichert sind und für sie auch seitens einer Krankenfürsorgeeinrichtung eines öffentlich-rechtlichen Dienstgebers Krankenfürsorge nicht vorgesehen ist.“
* **§ 56 Abs 2 Z 1, 2, 5, 6:** „der/die Ehegatte/Ehegattin oder eingetragene Partner/Partnerin;“ „die Kinder und die Wahlkinder;“ „die Stiefkinder und Enkel, wenn sie mit dem Versicherten ständig in Hausgemeinschaft leben;“
  „die Pflegekinder, wenn sie vom Versicherten unentgeltlich verpflegt werden oder das Pflegeverhältnis auf einer behördlichen Bewilligung beruht.“
* **§ 56 Abs 3:** „Kinder und Enkel (Abs. 2 Z. 2 bis 6) gelten als Angehörige bis zur Vollendung des 18. Lebensjahres. Nach diesem Zeitpunkt gelten sie als Angehörige, wenn und solange sie 1. sich in einer Schul- oder
  Berufsausbildung befinden, die ihre Arbeitskraft überwiegend beansprucht, längstens bis zur Vollendung des 27. Lebensjahres; […] 2. seit der Vollendung des 18. Lebensjahres oder seit dem Ablauf des in Z. 1 genannten Zeitraumes
  a) infolge Krankheit oder Gebrechens erwerbsunfähig sind oder b) erwerbslos sind; 3. an einem Programm der Europäischen Union zur Förderung der Mobilität junger Menschen teilnehmen, längstens bis zur Vollendung des 27. Lebensjahres.
  Die Angehörigeneigenschaft bleibt in den Fällen der Z 2 lit. b längstens für die Dauer von 24 Monaten ab den in Z 2 genannten Zeitpunkten gewahrt.“
* **§ 56 Abs 6 Satz 1:** „Als Angehörige/r gilt jeweils auch eine Person aus dem Kreis der Eltern, Wahl-, Stief- und Pflegeeltern, der Kinder, Wahl-, Stief- und Pflegekinder, der Enkel oder der Geschwister des/der Versicherten oder eine mit dem/der
  Versicherten nicht verwandte Person, die seit mindestens zehn Monaten mit ihm/ihr in Hausgemeinschaft lebt und a) sich der Erziehung eines oder mehrerer im gemeinsamen Haushalt lebender Kinder nach Abs. 3 erster Satz widmet, oder b) seit dieser
  Zeit unentgeltlich den Haushalt führt, wenn ein/e im gemeinsamen Haushalt lebende/r arbeitsfähige/r Ehegatte/Ehegattin oder eingetragene/r Partner/in nicht vorhanden ist.“
* **§ 56 Abs 8:** „Als Angehörige gelten auch die Eltern (Wahl-, Stief- und Pflegeeltern) des (der) Versicherten, wenn sie mit ihm (ihr) in Hausgemeinschaft leben und von ihm (ihr) ganz oder überwiegend erhalten werden.“
* **§ 20b Abs 1:** „Für Angehörige (§ 56) ist ein Zusatzbeitrag im Ausmaß von 3,4% der für den Versicherten (die Versicherte) heranzuziehenden Beitragsgrundlage (des Ruhegenusses bzw. der Pension) zu leisten. Der Zusatzbeitrag entfällt zur
  Gänze auf den (die) Versicherte(n).“
* **§ 20b Abs 3:** „Kein Zusatzbeitrag nach Abs. 1 ist einzuheben 1. für Personen nach § 56 Abs. 2 Z 2 bis 6 sowie Abs. 3 und 6a; 2. wenn und solange sich der (die) Angehörige der Erziehung eines oder mehrerer im gemeinsamen Haushalt lebender Kinder nach
  § 56 Abs. 3 erster Satz widmet oder durch mindestens vier Jahre hindurch der Kindererziehung gewidmet hat; 3. wenn und solange der (die) Angehörige Anspruch auf Pflegegeld zumindest in Höhe der Stufe 3 nach § 5 des Bundespflegegeldgesetzes oder nach
  den Bestimmungen der Landespflegegeldgesetze hat.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "B-KUVG §56" --gericht Justiz` (3 Treffer; beim VwGH 0 Treffer).
* **OGH RS0086022 (ECLI:AT:OGH0002:1990:RS0086022):** „Das B-KUVG räumt den Angehörigen eines Versicherten durchgehend einen eigenen Anspruch auf Leistungen der Krankenversicherung ein.“ Das Modell prüft deshalb die
  Voraussetzungen in der Person des Angehörigen (`anspruch`), nicht beim Versicherten.
* **OGH RS0134061 (10 ObS 3/22x):** betrifft den Vorrang des Anspruchs des Angehörigen bei Konkurrenz mit einem eigenständigen Sachleistungsanspruch in einem anderen Mitgliedstaat (Unionsrecht); nicht modelliert.

## Befunde

* **Die Eigenschaft als Angehöriger hängt am eigenen Krankenschutz (`eigener_schutz_geht_vor`):** Wer anderweitig krankenversichert ist, hat nach § 56 Abs 1 keinen Anspruch als Angehöriger.
* **Kinder bei der Ausbildung: 27 ist die Grenze (`ausbildung_endet_mit_27`):** Wer das 18. Lebensjahr vollendet hat, gilt in der Ausbildung nur bis zur Vollendung des 27. Lebensjahres als Angehöriger; anderen Gründen (Erwerbsunfähigkeit) setzt das Gesetz keine Altersgrenze.
* **Kinder zahlen keinen Zusatzbeitrag (`kinder_nie_zusatzbeitrag`):** § 20b Abs 3 Z 1 nimmt Kinder, Stiefkinder, Enkel und Pflegekinder aus. Die Ehegattin oder der Ehegatte zahlt 3,4 %, wenn weder Kindererziehung noch Pflegegeld ab Stufe 3 vorliegt (`ehegatte_zahlt_ohne_befreiung`, `befreiung_erziehung_oder_pflegegeld`).
* **Der Zusatzbeitrag wächst mit dem Bezug, aber nicht über die Höchstbeitragsgrundlage hinaus (`zusatzbeitrag_monoton`, `zusatzbeitrag_ueber_hoechstgrundlage_gleich`).**

Als „ausgewiesen“ gekennzeichnete Befunde entfalten nur die Definition (`decide` oder Umformung der Definition); sie sind keine zusätzliche Aussage über das Gesetz. Die Beispiele rechnen Zahlen vor.

**Annahmen und Lesarten:**
* Die Ausbildungsvoraussetzungen des § 56 Abs 3 Z 1 samt Studienförderungsbedingung (Familienbeihilfe oder ernsthaftes, zielstrebiges Studium) sind ein einziger Parameter (`ausbildungAnerkannt`).
* „Längstens für die Dauer von 24 Monaten“ (Abs 3 letzter Satz) liest das Modell so: Die Angehörigeneigenschaft Erwerbsloser besteht, solange weniger als 24 Monate seit dem Zeitpunkt nach Z 2 vergangen sind (`monateSeit`).
* Die Beitragsgrundlage des Zusatzbeitrags nimmt das Modell als monatlichen Bezug des Versicherten, gedeckelt nach § 19 Abs 6; die Rundung auf Cent ist kaufmännisch (Lesart; § 20b Abs 2 verweist auf die Vorschriften der Pflichtversicherung).
* Bei Abs 6 prüft das Modell die zehn Monate Hausgemeinschaft und die beiden Alternativen (Erziehung oder Haushaltsführung); dass nur eine einzige Person Angehörige nach Abs 6 sein kann, ist Parameter (`einzigePersonNachAbs6`).

## Nicht modelliert

* Angehörige nach Abs 6a (pflegende Personen), Abs 7 (frühere Ehegatten mit Unterhaltsanspruch), Abs 9 (ausgenommene Berufsgruppen), Abs 10 (Erwerbstätigkeit im Ausland), Abs 11 (Pflegekinder bei naher Verwandtschaft); Abs 4 (Ausbildung im Ausland).
* Die Aufteilung der Leistungen bei mehrfachem Anspruch (Abs 5), Fortdauer des Anspruchs nach dem Ende der Versicherung (§ 55), Eintreibung des Zusatzbeitrags (§ 20b Abs 2), Verzicht bei sozialer Schutzbedürftigkeit (§ 20b Abs 4).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.BKUVG.Angehoerige

open AustrianLawLean.BKUVG.Beitraege

/-- Das Verhältnis zum Versicherten nach § 56 Abs 2, 6 und 8 (soweit modelliert). -/
inductive Verhaeltnis where
  /-- Ehegatte oder eingetragener Partner (§ 56 Abs 2 Z 1). -/
  | ehegatte
  /-- Kind oder Wahlkind (§ 56 Abs 2 Z 2). -/
  | kind
  /-- Stiefkind oder Enkel, nur bei ständiger Hausgemeinschaft (§ 56 Abs 2 Z 5). -/
  | stiefkindOderEnkel
  /-- Pflegekind, nur bei unentgeltlicher Verpflegung oder behördlicher Bewilligung (§ 56 Abs 2 Z 6). -/
  | pflegekind
  /-- Eine Person nach § 56 Abs 6 (Verwandte oder Nichtverwandte mit mindestens zehn Monaten Hausgemeinschaft). -/
  | personNachAbs6
  /-- Eltern, Wahl-, Stief- oder Pflegeeltern, mit Hausgemeinschaft und überwiegender Erhaltung (§ 56 Abs 8). -/
  | elternNachAbs8
  deriving DecidableEq, Repr

/-- Sachverhalt eines möglichen Angehörigen (Eingabe des Aufrufers). -/
structure Sachverhalt where
  /-- Verhältnis zum Versicherten. -/
  verhaeltnis : Verhaeltnis
  /-- Vollendete Lebensjahre des Angehörigen. -/
  alter : Nat := 0
  /-- Gewöhnlicher Aufenthalt im Inland (§ 56 Abs 1; die Fiktion des Satzes 2 für Auslandsaufenthalte im Dienstauftrag ist Parameter des Aufrufers). -/
  aufenthaltInland : Bool := true
  /-- Der Angehörige ist nach diesem oder einem anderen Gesetz krankenversichert oder hat Krankenfürsorge einer Einrichtung eines öffentlich-rechtlichen Dienstgebers (§ 56 Abs 1). -/
  eigenerKrankenschutz : Bool := false
  /-- Ständige Hausgemeinschaft mit dem Versicherten (Abs 2 Z 5, Abs 8; für Abs 6 siehe `hausgemeinschaftMonate`). -/
  hausgemeinschaft : Bool := false
  /-- Pflegekind: unentgeltlich verpflegt oder behördliche Bewilligung (Abs 2 Z 6). -/
  pflegekindVoraussetzung : Bool := false
  /-- Eltern: ganz oder überwiegend vom Versicherten erhalten (Abs 8). -/
  ueberwiegendErhalten : Bool := false
  /-- Monate der Hausgemeinschaft mit dem Versicherten (Abs 6). -/
  hausgemeinschaftMonate : Nat := 0
  /-- Abs 6 lit a: widmet sich der Erziehung von im gemeinsamen Haushalt lebenden Kindern unter 18. -/
  erziehung : Bool := false
  /-- Abs 6 lit b: führt seit Beginn der Hausgemeinschaft unentgeltlich den Haushalt, ohne dass ein arbeitsfähiger Ehegatte im Haushalt lebt. -/
  haushaltsfuehrung : Bool := false
  /-- Abs 6 letzter Satz: Angehörige aus diesen Gründen kann nur eine einzige Person sein. -/
  einzigePersonNachAbs6 : Bool := true
  /-- Abs 3 Z 1 samt Studienförderungsbedingung: Schul- oder Berufsausbildung, die die Arbeitskraft überwiegend beansprucht. -/
  ausbildungAnerkannt : Bool := false
  /-- Abs 3 Z 2 lit a: seit dem 18. Lebensjahr oder dem Ablauf des Zeitraums nach Z 1 infolge Krankheit oder Gebrechens erwerbsunfähig. -/
  erwerbsunfaehig : Bool := false
  /-- Abs 3 Z 2 lit b: erwerbslos. -/
  erwerbslos : Bool := false
  /-- Monate seit dem Zeitpunkt nach Abs 3 Z 2 (Vollendung des 18. Lebensjahres oder Ende der Ausbildung), für die 24-Monate-Grenze der Erwerbslosigkeit. -/
  monateSeit : Nat := 0
  /-- Abs 3 Z 3: Teilnahme an einem Programm der Europäischen Union zur Förderung der Mobilität junger Menschen. -/
  euMobilitaet : Bool := false

/-- Gründe, aus denen jemand kein Angehöriger mit Anspruch ist. -/
inductive Grund where
  /-- Kein gewöhnlicher Aufenthalt im Inland (§ 56 Abs 1). -/
  | aufenthaltAusland
  /-- Eigener Krankenschutz oder Krankenfürsorge (§ 56 Abs 1). -/
  | eigenerKrankenschutz
  /-- Altersgrenze des Abs 3 überschritten und kein Verlängerungsgrund erfüllt. -/
  | altersgrenze
  /-- Eine Voraussetzung des Verhältnisses nach Abs 2, 6 oder 8 fehlt (Hausgemeinschaft, Verpflegung, Erhaltung, zehn Monate). -/
  | voraussetzungFehlt
  deriving DecidableEq, Repr

/-- Ergebnis: Angehöriger mit Anspruch oder nicht, mit dem Grund. -/
inductive Ergebnis where
  /-- Die Person gilt als Angehöriger mit Anspruch nach § 56 (soweit modelliert). -/
  | angehoeriger
  /-- Die Person ist nicht anspruchsberechtigt; der Grund ist genannt. -/
  | keinAngehoeriger (grund : Grund)
  deriving DecidableEq, Repr

/-- § 56 Abs 3: Kinder und Enkel gelten bis zur Vollendung des 18. Lebensjahres als Angehörige; danach in der Ausbildung bis zur Vollendung des 27. Lebensjahres, bei Erwerbsunfähigkeit
    ohne Altersgrenze, bei Erwerbslosigkeit während 24 Monaten und bei Teilnahme an einem EU-Mobilitätsprogramm bis zur Vollendung des 27. Lebensjahres. -/
def kindAltersregel (s : Sachverhalt) : Bool :=
  decide (s.alter < 18) ||
  (decide (s.alter < 27) && (s.ausbildungAnerkannt || s.euMobilitaet)) ||
  s.erwerbsunfaehig ||
  (s.erwerbslos && decide (s.monateSeit < 24))

/-- § 56 Abs 1 bis 3, 6, 8: Hat die Person Anspruch als Angehöriger? Die Prüfung nach Abs 1 (Aufenthalt, anderer Krankenschutz) kommt vor der Prüfung des Verhältnisses. -/
def anspruch (s : Sachverhalt) : Ergebnis :=
  if s.aufenthaltInland = false then .keinAngehoeriger .aufenthaltAusland
  else if s.eigenerKrankenschutz = true then .keinAngehoeriger .eigenerKrankenschutz
  else match s.verhaeltnis with
    | .ehegatte => .angehoeriger
    | .kind => if kindAltersregel s then .angehoeriger else .keinAngehoeriger .altersgrenze
    | .stiefkindOderEnkel =>
        if s.hausgemeinschaft = false then .keinAngehoeriger .voraussetzungFehlt
        else if kindAltersregel s then .angehoeriger else .keinAngehoeriger .altersgrenze
    | .pflegekind =>
        if s.pflegekindVoraussetzung = false then .keinAngehoeriger .voraussetzungFehlt
        else if kindAltersregel s then .angehoeriger else .keinAngehoeriger .altersgrenze
    | .personNachAbs6 =>
        if decide (10 ≤ s.hausgemeinschaftMonate) && (s.erziehung || s.haushaltsfuehrung) && s.einzigePersonNachAbs6 then .angehoeriger
        else .keinAngehoeriger .voraussetzungFehlt
    | .elternNachAbs8 =>
        if s.hausgemeinschaft && s.ueberwiegendErhalten then .angehoeriger else .keinAngehoeriger .voraussetzungFehlt

/-- Befund (ausgewiesen: entfaltet die Definition; OGH RS0086022 in Verbindung mit § 56 Abs 1): Wer anderweitig krankenversichert ist (und im Inland lebt), hat keinen Anspruch als Angehöriger, gleich in welchem Verhältnis. -/
theorem eigener_schutz_geht_vor (s : Sachverhalt) (h1 : s.aufenthaltInland = true) (h2 : s.eigenerKrankenschutz = true) :
    anspruch s = .keinAngehoeriger .eigenerKrankenschutz := by
  simp [anspruch, h1, h2]

/-- Befund (ausgewiesen: entfaltet die Definition): Wer als Kind das 18. Lebensjahr vollendet hat, gilt in der Ausbildung nur bis zur Vollendung des 27. Lebensjahres als Angehöriger: Mit 27 Jahren und ohne anderen Grund
    (nicht erwerbsunfähig, nicht erwerbslos, kein EU-Programm) ist die Angehörigeneigenschaft weg. -/
theorem ausbildung_endet_mit_27 (s : Sachverhalt) (hv : s.verhaeltnis = .kind) (ha : 27 ≤ s.alter) (hi : s.aufenthaltInland = true)
    (hk : s.eigenerKrankenschutz = false) (he : s.erwerbsunfaehig = false) (hl : s.erwerbslos = false) :
    anspruch s = .keinAngehoeriger .altersgrenze := by
  have : kindAltersregel s = false := by
    unfold kindAltersregel
    have h1 : ¬ s.alter < 18 := by omega
    have h2 : ¬ s.alter < 27 := by omega
    simp [h1, h2, he, hl]
  simp [anspruch, hv, hi, hk, this]

/-- Befund (ausgewiesen: entfaltet die Definition): Ein Kind unter 18 Jahren mit Aufenthalt im Inland und ohne eigenen Krankenschutz hat stets Anspruch (Nicht-Leerheit der Altersregel). -/
theorem kind_unter_18 (s : Sachverhalt) (hv : s.verhaeltnis = .kind) (ha : s.alter < 18) (hi : s.aufenthaltInland = true)
    (hk : s.eigenerKrankenschutz = false) : anspruch s = .angehoeriger := by
  have : kindAltersregel s = true := by simp [kindAltersregel, ha]
  simp [anspruch, hv, hi, hk, this]

/-- § 20b Abs 3: Ist für diesen Angehörigen ein Zusatzbeitrag einzuheben? Nicht bei Kindern, Stiefkindern, Enkeln und Pflegekindern (Z 1), nicht solange der Angehörige sich der Erziehung
    von Kindern im gemeinsamen Haushalt widmet oder dies vier Jahre lang getan hat (`erziehung`, Z 2), nicht bei Anspruch auf Pflegegeld ab Stufe 3 (Z 3). -/
def zusatzbeitragPflichtig (v : Verhaeltnis) (erziehung : Bool) (pflegegeldStufe : Nat) : Bool :=
  !(v == .kind || v == .stiefkindOderEnkel || v == .pflegekind) && !erziehung && decide (pflegegeldStufe < 3)

/-- § 20b Abs 1: Der Zusatzbeitrag in Cent, 3,4 % der Beitragsgrundlage des Versicherten (Bezug je Beitragszeitraum, gedeckelt nach § 19 Abs 6), kaufmännisch gerundet (Lesart). -/
def zusatzbeitrag (hbgTag bezug : Nat) : Nat := rundeKaufm (beitragsgrundlage hbgTag beitragszeitraumTage bezug * 3400) 100000

/-- Befund (ausgewiesen: entfaltet die Definition): Für Kinder, Stiefkinder, Enkel und Pflegekinder ist nie ein Zusatzbeitrag einzuheben (§ 20b Abs 3 Z 1). -/
theorem kinder_nie_zusatzbeitrag (v : Verhaeltnis) (h : v = .kind ∨ v = .stiefkindOderEnkel ∨ v = .pflegekind) (e : Bool) (st : Nat) :
    zusatzbeitragPflichtig v e st = false := by
  rcases h with h | h | h <;> simp [zusatzbeitragPflichtig, h]

/-- Befund (Nicht-Leerheit): Ehegatte ohne Kindererziehung und ohne Pflegegeld zahlt den Zusatzbeitrag. -/
theorem ehegatte_zahlt_ohne_befreiung : zusatzbeitragPflichtig .ehegatte false 0 = true ∧ zusatzbeitragPflichtig .ehegatte false 2 = true := by
  decide

/-- Befund (ausgewiesen: entfaltet die Definition): Kindererziehung oder Pflegegeld ab Stufe 3 befreien auch den Ehegatten und die Eltern. -/
theorem befreiung_erziehung_oder_pflegegeld (v : Verhaeltnis) :
    zusatzbeitragPflichtig v true 0 = false ∧ zusatzbeitragPflichtig v false 3 = false := by
  cases v <;> simp [zusatzbeitragPflichtig]

/-- Befund: Der Zusatzbeitrag ist monoton im Bezug des Versicherten. -/
theorem zusatzbeitrag_monoton (hbgTag b b' : Nat) (h : b ≤ b') : zusatzbeitrag hbgTag b ≤ zusatzbeitrag hbgTag b' := by
  unfold zusatzbeitrag beitragsgrundlage rundeKaufm
  have : min b (hbgTag * beitragszeitraumTage) ≤ min b' (hbgTag * beitragszeitraumTage) := by omega
  have h2 := Nat.mul_le_mul_right 3400 this
  omega

/-- Befund: Über der Höchstbeitragsgrundlage steigt der Zusatzbeitrag nicht mehr. -/
theorem zusatzbeitrag_ueber_hoechstgrundlage_gleich (hbgTag b b' : Nat) (h : hbgTag * beitragszeitraumTage ≤ b) (h' : hbgTag * beitragszeitraumTage ≤ b') :
    zusatzbeitrag hbgTag b = zusatzbeitrag hbgTag b' := by
  unfold zusatzbeitrag beitragsgrundlage
  have e1 : min b (hbgTag * beitragszeitraumTage) = hbgTag * beitragszeitraumTage := by omega
  have e2 : min b' (hbgTag * beitragszeitraumTage) = hbgTag * beitragszeitraumTage := by omega
  rw [e1, e2]

/-! ## Beispiele (jeder Ausgang) -/

/-- Beispiele: Ehegatte angehörig; Kind (17) angehörig; Kind (20, in Ausbildung) angehörig; Kind (27, in Ausbildung) nicht (Altersgrenze); Stiefkind ohne Hausgemeinschaft nicht
    (Voraussetzung fehlt); Ehegatte mit eigenem Krankenschutz nicht; Ehegatte im Ausland nicht; Person nach Abs 6 mit neun Monaten nicht, mit zehn Monaten und Erziehung angehörig. -/
theorem anspruch_beispiele :
    anspruch { verhaeltnis := .ehegatte } = .angehoeriger ∧
    anspruch { verhaeltnis := .kind, alter := 17 } = .angehoeriger ∧
    anspruch { verhaeltnis := .kind, alter := 20, ausbildungAnerkannt := true } = .angehoeriger ∧
    anspruch { verhaeltnis := .kind, alter := 27, ausbildungAnerkannt := true } = .keinAngehoeriger .altersgrenze ∧
    anspruch { verhaeltnis := .stiefkindOderEnkel, alter := 10 } = .keinAngehoeriger .voraussetzungFehlt ∧
    anspruch { verhaeltnis := .ehegatte, eigenerKrankenschutz := true } = .keinAngehoeriger .eigenerKrankenschutz ∧
    anspruch { verhaeltnis := .ehegatte, aufenthaltInland := false } = .keinAngehoeriger .aufenthaltAusland ∧
    anspruch { verhaeltnis := .personNachAbs6, hausgemeinschaftMonate := 9, erziehung := true } = .keinAngehoeriger .voraussetzungFehlt ∧
    anspruch { verhaeltnis := .personNachAbs6, hausgemeinschaftMonate := 10, erziehung := true } = .angehoeriger := by
  decide

/-- Beispiel (Erwerbslosigkeit, 24 Monate): Ein Kind von 19 Jahren, erwerbslos, 23 Monate nach dem Zeitpunkt, gilt noch als Angehöriger; nach 24 Monaten nicht mehr (Lesart zur Dauer). -/
theorem erwerbslos_24_monate :
    anspruch { verhaeltnis := .kind, alter := 20, erwerbslos := true, monateSeit := 23 } = .angehoeriger ∧
    anspruch { verhaeltnis := .kind, alter := 20, erwerbslos := true, monateSeit := 24 } = .keinAngehoeriger .altersgrenze := by
  decide

/-- Beispiel (Zusatzbeitrag): Bei einem Bezug von 4 000 Euro (400 000 Cent) kostet der Zusatzbeitrag 13 600 Cent (3,4 %); über der Höchstbeitragsgrundlage 6 930 Euro (2026) sind es 23 562 Cent
    (693 000 Cent mal 3,4 %). -/
theorem zusatzbeitrag_beispiele :
    zusatzbeitrag ASVG.Beitragsgrundlage.hbgTag2026 400000 = 13600 ∧
    zusatzbeitrag ASVG.Beitragsgrundlage.hbgTag2026 1000000 = 23562 := by
  decide

end AustrianLawLean.BKUVG.Angehoerige
