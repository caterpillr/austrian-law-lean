import AustrianLawLean.KtnProstG.Verfahren

/-!
# Kärntner Prostitutionsgesetz (K-PRG) – Verbote, Bewilligungsvoraussetzungen, Betrieb, Änderung und Strafen

Fassung: RIS, Landesrecht konsolidiert Kärnten, „Fassung vom 26.12.2026“; Gesetzesnummer 10000126. Dokumentnummern:
§ 3 LKT40008307, § 6 LKT40009547, § 7 LKT40008311, § 8 LKT40008312, § 9 LKT40008313, § 11 LKT40009549, § 16 LKT40009550.
Abgefragt am 26. Dezember 2026.

§ 3 Abs 1 lit b K-PRG: „keinen nach § 2 der Verordnung des Bundesministers für Gesundheit und Umweltschutz über die gesundheitliche
Überwachung von Personen, die der Prostitution nachgehen, BGBl. Nr. 314/1974, in der Fassung BGBl. Nr. 591/1993, ausgestellten, mit
einem Lichtbild versehenen gültigen Ausweis besitzen.“

§ 6 Abs 1 K-PRG: „Die Bordellbewilligung darf nur natürlichen Personen mit österreichischer Staatsbürgerschaft oder Personen, die
österreichischen Staatsbürgern gleichgestellt sind, erteilt werden.“

§ 8 Abs 4 K-PRG: „Kann der Besucher im Zweifelsfall seine Volljährigkeit nicht nachweisen, so ist ihm der Zutritt zu untersagen.“

§ 9 Satz 2 K-PRG: „Der Bewilligungsinhaber hat die Unterbrechung und eine vor Ablauf dieser sechs Monate beabsichtigte Wiederaufnahme
des Betriebes der Behörde vorher anzuzeigen.“

§ 11 K-PRG: „Jede Änderung des Betriebes eines Bordells bedarf vor ihrer Ausführung der Bewilligung, wenn sie sich auf von der
Bewilligung erfasste Tatbestände erstreckt. Dies gilt in gleicher Weise für eine Änderung in der Person des Geschäftsführers (§ 6
Abs. 4) oder der verantwortlichen Person oder Personen (§ 4 Abs. 3 lit. g).“

§ 16 Abs 3 K-PRG: „Eine Übertretung der im § 13 Abs. 1 angeordneten Auskunftsverpflichtung liegt nicht vor, wenn sich ein zur Auskunft
Verpflichteter der Auskunft entschlägt, um sich nicht selbst zu beschuldigen oder nahe Angehörige der Gefahr einer Verfolgung
auszusetzen.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

* LVwG Kärnten, 29. 11. 2018, KLVwG-1854/5/2018 (Rechtssatz): Das Gesetz kennt den Terminus ‚Verlängerung der Betriebsbewilligung‘ nicht; ein solcher
  Antrag ist als Neuantrag zu werten. Das Modell rechnet ihn als neue Bewilligung (`antragsart`). Ein zweiter Rechtssatz derselben
  Entscheidung geht davon aus, dass nach Ablauf der befristeten Bewilligung geänderte sachliche Voraussetzungen die neue
  Bewilligung hindern, und hält § 7 lit b nicht für verfassungswidrig. Für § 7 lit h ist die neue Prüfung eine **Anwendung**
  (§ 11 Satz 3 nimmt nur die Änderung aus).
* LVwG Kärnten (vormals KUVS), 10. 4. 2014, KUVS-2199-2200/8/2013 (Rechtssatz): Das Zeitungsinserat »Hast du schon einmal« ist
  als Angebot eine verbotene Anbahnung nach § 3 Abs 2 lit a; anbahnen ist jede erkennbare Absicht, sich gegen Entgelt fremden
  Personen hinzugeben.
* Weitere Rechtssätze zur Abgrenzung (Einordnung der Wertungen `anbahnung`, `aufdringlich`, `stoerend`; **Anwendung**):
  KLVwG-2746/2/2015 (30. 3. 2016: die Angabe »Tantra-Ritual-Massage« auf der Homepage allein ist keine Anbahnung),
  KLVwG-2439-2441/4/2014 (9. 12. 2014: eine solche Massage mit der Hand bis zum Samenerguss ist Anbahnung), KLVwG-312/4/2015
  (31. 3. 2016: ein Werbeanhänger mit fast nackter Frau stört; die Inhaberin haftet nicht, wenn sie ihn weder bestellt noch
  aufgestellt hat), KLVwG-509/6/2015 (2. 6. 2015: ein Flyer mit Frauensilhouette stört nicht), KLVwG-2870/5/2014
  (2. 12. 2014: eine Werbeplane mit Text und Frau in halterlosen Strümpfen stört).
* VfGH, VwGH, Justiz und LVwG: Suche ‚Kärntner Prostitutionsgesetz‘ und nach den Normen §§ 7, 8, 9 (Suchstand 26. 12. 2026); zu § 8,
  § 9 Satz 2 und § 16 Abs 3 kein Rechtssatz.

## Geltungsbeginn

§§ 3, 8 und 9 stehen im RIS mit Fassungsbeginn 10. November 2012 (LGBl. Nr. 105/2012), §§ 6, 11 und 16 mit 1. Jänner 2014. Frühere
Fassungen sind nicht gelesen. §§ 3, 8 und 9 geben vor dem 10. November 2012 `none`, §§ 6, 11 und 16 vor dem 1. Jänner 2014.
Die Übergangsbestimmungen der Novellen stehen in `KtnProstG.Verfahren`.

## Befunde

* **Ein Verlängerungsantrag ist ein Neuantrag** (LVwG Kärnten): Es gilt das Verfahren einer neuen Bewilligung, und dabei ist auch
  der Umkreis von 300 m zu prüfen (Anwendung). Das Modell prüft die Voraussetzungen selbst hier nicht.
* **Im Zweifel kein Zutritt:** Kann eine Besucherin oder ein Besucher die Volljährigkeit nicht nachweisen, ist der Zutritt zu
  untersagen, auch wenn die Person in Wahrheit volljährig ist (§ 8 Abs 4; `zweifel_ohne_nachweis`).
* **Wer die Auskunft aus Selbstschutz verweigert, begeht keine Übertretung** (§ 16 Abs 3), wohl aber, wer den Zutritt verweigert.

## Nicht modelliert

* § 3 Abs 2 lit b und c (siehe auch `KtnProstG.Querschnitt`), lit e (Zuhälter), § 4 Abs 3 und 4 (Antragsinhalt).
* § 6 Abs 3 (siehe `KtnProstG.Querschnitt.verlaesslichkeitAusgeschlossen`).
* § 8 Abs 2 lit a bis c, e bis h, § 8 Abs 3 und 5, § 10 Abs 1 Satz 3 bis 5, § 12, § 13, § 14, § 15.
* § 8 Abs 2 lit d Z 1 (Meldung einen Tag vor Beginn der Ausübung) steht in `KtnProstG.Querschnitt` (`meldung_ein_tag_grenze`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 3, 6, 8, 9, 11 und 16 Abs 3 K-PRG (Verbote, Betrieb, Änderung, Strafen) | `zweifel_ohne_nachweis`, `aenderung_person`

namespace AustrianLawLean.KtnProstG.Betrieb

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.LandesProstitution.Gemeinsam (zeitfolge unter18)

/-- §§ 3, 8 und 9 (seit 10. November 2012). -/
def ab2012 (t : Datum) : Bool := zeitfolge ⟨2012, 11, 10⟩ t

open AustrianLawLean.KtnProstG.Verfahren (ab2014)

/-! ## Verbote (§ 3 Abs 1 lit b und Abs 2 lit d und f) -/

/-- § 3 Abs 1 lit b: Ohne gültigen Ausweis mit Lichtbild darf die Prostitution nicht angebahnt oder ausgeübt werden. `some true` =
das Verbot greift. (Lit a, die Eigenberechtigung, rechnet `KtnProstG.Querschnitt.eigenberechtigt`.) -/
def ausweisVerbot (stichtag : Datum) (gueltigerAusweis : Bool) : Option Bool :=
  if ab2012 stichtag then some (!gueltigerAusweis) else none

example : ausweisVerbot ⟨2026, 1, 1⟩ false = some true ∧ ausweisVerbot ⟨2026, 1, 1⟩ true = some false ∧
    ausweisVerbot ⟨2012, 11, 9⟩ true = none := by decide

/-- § 3 Abs 2 lit a, d und f: eine Werbung oder ein Angebot, das Prostitution betrifft. Die Angaben zu lit d betreffen nur
Werbung für Bordelle und deren Kennzeichnung oder Beleuchtung. -/
structure Werbung where
  /-- lit a: Anbahnung der Prostitution außerhalb bewilligter Bordelle, etwa ein Inserat mit einem Angebot (Wertung). -/
  anbahnung : Wertung
  /-- lit d: aufdringliche Kennzeichnung oder Beleuchtung (Wertung). -/
  aufdringlich : Wertung
  /-- lit d: in der Öffentlichkeit das sittliche Empfinden störend (Wertung). -/
  stoerend : Wertung
  /-- lit d: an einem Ort, an dem sich Kinder und Jugendliche häufig aufhalten (Schulen, Kindergärten, Jugendzentren, Sportstätten,
  Kinderspielplätze). -/
  ortMitKindern : Bool
  /-- lit f: Bewerben sexueller Handlungen, die geeignet sind, Krankheiten zu übertragen. -/
  unsafeSex : Bool

/-- § 3 Abs 2 lit a, d und f: Ist die Werbung verboten? Die verbotene Anbahnung, ein Ort mit Kindern oder Unsafe-Sex-Angebote
genügen je für sich. -/
def werbungVerboten (stichtag : Datum) (w : Werbung) : Option Wertung :=
  if ab2012 stichtag then
    some (Wertung.oder w.anbahnung
      (Wertung.oder (Wertung.ofBool (w.ortMitKindern || w.unsafeSex)) (Wertung.oder w.aufdringlich w.stoerend)))
  else none

/-- Bordellwerbung an einem Ort mit Kindern (etwa ein Plakat vor einer Schule) ist verboten, auch wenn es weder aufdringlich noch störend ist. -/
theorem werbung_bei_kindern (w : Werbung) (h : w.ortMitKindern = true) :
    werbungVerboten ⟨2026, 1, 1⟩ w = some .ja := by
  have : ab2012 ⟨2026, 1, 1⟩ = true := by decide
  cases ha : w.anbahnung <;> simp [werbungVerboten, this, h, ha] <;> rfl

example : werbungVerboten ⟨2026, 1, 1⟩ ⟨.nein, .nein, .nein, false, false⟩ = some .nein ∧
    werbungVerboten ⟨2026, 1, 1⟩ ⟨.ja, .nein, .nein, false, false⟩ = some .ja ∧
    werbungVerboten ⟨2026, 1, 1⟩ ⟨.nein, .offen, .nein, false, false⟩ = some .offen ∧
    werbungVerboten ⟨2026, 1, 1⟩ ⟨.nein, .nein, .ja, false, false⟩ = some .ja ∧
    werbungVerboten ⟨2026, 1, 1⟩ ⟨.nein, .nein, .nein, true, false⟩ = some .ja ∧
    werbungVerboten ⟨2026, 1, 1⟩ ⟨.nein, .nein, .nein, false, true⟩ = some .ja := by decide

/-! ## Persönliche Voraussetzungen (§ 6 Abs 1 und 2, Abs 4 und 5) -/

/-- § 6 Abs 1 bis 2: Wer die Bewilligung erhalten kann. -/
inductive Antragsteller where
  /-- Natürliche Person: Staatsbürgerschaft oder Gleichstellung (Abs 1a), Eigenberechtigung und Verlässlichkeit (Abs 2). -/
  | natuerlich (staatsangehoerigOderGleichgestellt eigenberechtigt : Bool) (verlaesslich : Wertung)
  /-- Juristische Person mit Sitz im Inland oder gleichgestellt; sie muss einen Geschäftsführer bestellen (Abs 4), der die
  Voraussetzungen einer natürlichen Person erfüllt. -/
  | juristisch (sitzInlandOderGleichgestellt geschaeftsfuehrerBestellt : Bool) (geschaeftsfuehrer : Wertung)

/-- § 6 Abs 1, 2 und 4: Sind die persönlichen Voraussetzungen erfüllt? Ohne bestellten Geschäftsführer scheidet die juristische
Person aus. -/
def persoenlichGeeignet (stichtag : Datum) : Antragsteller → Option Wertung
  | a => if ab2014 stichtag then some (match a with
      | .natuerlich s e v => Wertung.und (Wertung.ofBool (s && e)) v
      | .juristisch s b w => Wertung.und (Wertung.ofBool (s && b)) w) else none

/-- § 6 Abs 5: Die verantwortliche Person muss dieselben persönlichen Voraussetzungen haben wie eine natürliche Person, die um die
Bewilligung wirbt. -/
def verantwortlicheGeeignet (stichtag : Datum) (staatsangehoerigOderGleichgestellt eigenberechtigt : Bool)
    (verlaesslich : Wertung) : Option Wertung :=
  persoenlichGeeignet stichtag (.natuerlich staatsangehoerigOderGleichgestellt eigenberechtigt verlaesslich)

/-- Eine juristische Person ohne Geschäftsführer scheidet aus, die verantwortliche Person braucht dieselbe Staatsbürgerschaft. -/
theorem juristisch_ohne_geschaeftsfuehrer :
    persoenlichGeeignet ⟨2026, 1, 1⟩ (.juristisch true false .offen) = some .nein ∧
    persoenlichGeeignet ⟨2026, 1, 1⟩ (.juristisch true true .ja) = some .ja ∧
    persoenlichGeeignet ⟨2026, 1, 1⟩ (.juristisch true true .offen) = some .offen ∧
    persoenlichGeeignet ⟨2026, 1, 1⟩ (.juristisch false true .ja) = some .nein ∧
    verantwortlicheGeeignet ⟨2026, 1, 1⟩ false true .ja = some .nein ∧
    verantwortlicheGeeignet ⟨2026, 1, 1⟩ true true .offen = some .offen ∧
    persoenlichGeeignet ⟨2013, 12, 31⟩ (.natuerlich true true .ja) = none := by decide

/-! ## Betrieb (§ 8 Abs 1, Abs 2 lit d, Abs 4; § 9 Satz 2) -/

/-- § 8 Abs 1: Der Ausweis für die Überlassung der Räume. -/
structure Ausweis where
  vorhanden : Bool
  /-- Z 1: nach dem wöchentlichen Untersuchungsvermerk frei von Geschlechtskrankheiten. -/
  ohneGeschlechtskrankheit : Bool
  /-- Z 2: keine HIV-Infektion nach der Untersuchung nach § 4 AIDS-Gesetz 1993. -/
  ohneHiv : Bool

/-- § 8 Abs 1: Dürfen die Räume der Person überlassen werden? `vomVerbotErfasst` ist die Wertung zu § 3 Abs 1 lit a
(Eigenberechtigung). -/
def ueberlassungZulaessig (stichtag : Datum) (vomVerbotErfasst : Wertung) (a : Ausweis) : Option Wertung :=
  if ab2012 stichtag then
    some (Wertung.und (Wertung.nicht vomVerbotErfasst)
      (Wertung.ofBool (a.vorhanden && a.ohneGeschlechtskrankheit && a.ohneHiv)))
  else none

/-- Ein gültiger Ausweis. -/
def beispielAusweis : Ausweis := { vorhanden := true, ohneGeschlechtskrankheit := true, ohneHiv := true }

example : ueberlassungZulaessig ⟨2026, 1, 1⟩ .nein beispielAusweis = some .ja ∧
    ueberlassungZulaessig ⟨2026, 1, 1⟩ .offen beispielAusweis = some .offen ∧
    ueberlassungZulaessig ⟨2026, 1, 1⟩ .offen { beispielAusweis with vorhanden := false } = some .nein ∧
    ueberlassungZulaessig ⟨2026, 1, 1⟩ .ja beispielAusweis = some .nein := by decide

/-- § 8 Abs 4: Ist einer Besucherin oder einem Besucher der Zutritt zu untersagen? Minderjährigen ist er verboten; bei Zweifeln an der
Volljährigkeit ist zu prüfen, und kann die Person sie nicht nachweisen, ist er zu untersagen. `false` heißt nur: nicht nach Abs 4;
andere Gründe (§ 8 Abs 3, Störung von Ruhe und Ordnung) sind nicht geprüft. `none`: Stichtag vor dem
10. November 2012 oder keine mögliche Zeitfolge. -/
def zutrittZuUntersagen (geburt stichtag : Datum) (zweifel nachgewiesen : Bool) : Option Bool :=
  if ab2012 stichtag then
    (unter18 geburt stichtag).map (fun u => u || (zweifel && !nachgewiesen))
  else none

/-- Auch eine volljährige Person wird abgewiesen, wenn sie im Zweifelsfall keinen Nachweis hat. -/
theorem zweifel_ohne_nachweis :
    zutrittZuUntersagen ⟨2000, 1, 1⟩ ⟨2026, 1, 1⟩ true false = some true ∧
    zutrittZuUntersagen ⟨2000, 1, 1⟩ ⟨2026, 1, 1⟩ true true = some false ∧
    zutrittZuUntersagen ⟨2000, 1, 1⟩ ⟨2026, 1, 1⟩ false false = some false ∧
    zutrittZuUntersagen ⟨2009, 1, 1⟩ ⟨2026, 1, 1⟩ false true = some true := by decide +kernel

/-- § 8 Abs 2 lit d Z 2 und 3: Änderungen von Name und Anschrift und die Beendigung der Ausübung sind dem Bürgermeister und der
Strafbehörde bekannt zu geben, die Änderungen unverzüglich; die Beendigung ohne genannte Frist. -/
inductive Mitteilung where
  | aenderungNameOderAnschrift | beendigung
  deriving DecidableEq, Repr

/-- Die Frist der Mitteilung: `some true` = „unverzüglich“, `none` = keine Frist genannt. -/
def mitteilungUnverzueglich : Mitteilung → Option Bool
  | .aenderungNameOderAnschrift => some true
  | .beendigung => none

example : mitteilungUnverzueglich .beendigung = none ∧ mitteilungUnverzueglich .aenderungNameOderAnschrift = some true := by
  decide

/-- § 9 Satz 2: Die Unterbrechung und eine vor Ablauf der sechs Monate beabsichtigte Wiederaufnahme sind der Behörde vorher
anzuzeigen. `ja`: die Anzeige liegt vor dem Ereignis, am selben Tag ist die Reihenfolge unbekannt (`offen`). -/
def vorherAngezeigt (anzeige ereignis : Datum) : Option Wertung :=
  if ab2012 ereignis && anzeige.gueltig then
    some (if Datum.lt anzeige ereignis then .ja else if anzeige = ereignis then .offen else .nein)
  else none

example : vorherAngezeigt ⟨2026, 3, 1⟩ ⟨2026, 3, 2⟩ = some .ja ∧ vorherAngezeigt ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ = some .offen ∧
    vorherAngezeigt ⟨2026, 3, 3⟩ ⟨2026, 3, 2⟩ = some .nein := by decide

/-! ## Änderung und Verlängerung (§ 11) -/

/-- Was beantragt wird. -/
inductive Vorhaben where
  /-- Änderung des Betriebs, die sich auf von der Bewilligung erfasste Tatbestände erstreckt. -/
  | aenderungErfasst
  /-- Änderung des Betriebs, die sich nicht darauf erstreckt. -/
  | aenderungSonst
  /-- Wechsel des Geschäftsführers oder einer verantwortlichen Person (Satz 2). -/
  | wechselDerPerson
  /-- „Verlängerung“ einer befristeten Bewilligung (kein Begriff des Gesetzes). -/
  | verlaengerung

/-- Art des Verfahrens. -/
inductive Verfahrensart where
  | keineBewilligungNoetig | aenderungsbewilligung | neueBewilligung
  deriving DecidableEq, Repr

/-- § 11 Satz 1 und 2 mit LVwG Kärnten KLVwG-1854/5/2018: Welches Verfahren braucht das Vorhaben? -/
def antragsart (stichtag : Datum) (v : Vorhaben) : Option Verfahrensart :=
  if ab2014 stichtag then some (match v with
    | .aenderungErfasst | .wechselDerPerson => .aenderungsbewilligung
    | .aenderungSonst => .keineBewilligungNoetig
    | .verlaengerung => .neueBewilligung) else none

/-- Ein Wechsel der verantwortlichen Person braucht eine Bewilligung, auch wenn sich am Betrieb sonst nichts ändert. -/
theorem aenderung_person :
    antragsart ⟨2026, 1, 1⟩ .wechselDerPerson = some .aenderungsbewilligung ∧
    antragsart ⟨2026, 1, 1⟩ .aenderungSonst = some .keineBewilligungNoetig ∧
    antragsart ⟨2026, 1, 1⟩ .verlaengerung = some .neueBewilligung := by decide

/-- § 7 lit b und h bei diesem Vorhaben: bei einer neuen Bewilligung (auch „Verlängerung“) immer zu prüfen (Anwendung des
Rechtssatzes), bei einer Änderungsbewilligung nach § 11 Satz 3 nur nach `KtnProstG.Verfahren.pruefungLitB`; ohne
Bewilligungspflicht gar nicht. `none` bei der Änderungsbewilligung: dort die Rechnung des Verfahrensmoduls. -/
def abstandBeiVorhabenZuPruefen : Verfahrensart → Option Bool
  | .neueBewilligung => some true
  | .keineBewilligungNoetig => some false
  | .aenderungsbewilligung => none

example : abstandBeiVorhabenZuPruefen .neueBewilligung = some true ∧
    abstandBeiVorhabenZuPruefen .keineBewilligungNoetig = some false ∧
    abstandBeiVorhabenZuPruefen .aenderungsbewilligung = none := by decide

/-! ## Strafen (§ 16 Abs 3) -/

/-- § 16 Abs 3: Bei der Auskunftspflicht des § 13 Abs 1 liegt keine Übertretung vor, wenn sich die
Person der Auskunft entschlägt, um sich selbst nicht zu beschuldigen oder nahe Angehörige nicht der Verfolgung auszusetzen. -/
structure Verweigerung where
  /-- Die Person ist nach § 13 Abs 1 zur Auskunft verpflichtet. -/
  auskunftspflichtig : Bool
  /-- Verweigert wird die Auskunft (nicht der Zutritt). -/
  nurAuskunft : Bool
  /-- Grund: Selbstbelastung oder Gefahr der Verfolgung naher Angehöriger. -/
  selbstOderAngehoerige : Bool

/-- Liegt eine Übertretung nach § 16 Abs 1 lit b Z 5 vor, soweit die Person die Mitwirkung verweigert? -/
def uebertretungDurchVerweigerung (stichtag : Datum) (v : Verweigerung) : Option Bool :=
  if ab2014 stichtag then
    some (v.auskunftspflichtig && !(v.nurAuskunft && v.selbstOderAngehoerige))
  else none

/-- Aus Selbstschutz die Auskunft verweigern ist keine Übertretung, den Zutritt verweigern schon. -/
theorem selbstschutz_nur_auskunft :
    uebertretungDurchVerweigerung ⟨2026, 1, 1⟩ ⟨true, true, true⟩ = some false ∧
    uebertretungDurchVerweigerung ⟨2026, 1, 1⟩ ⟨true, false, true⟩ = some true ∧
    uebertretungDurchVerweigerung ⟨2026, 1, 1⟩ ⟨true, true, false⟩ = some true ∧
    uebertretungDurchVerweigerung ⟨2026, 1, 1⟩ ⟨false, true, false⟩ = some false := by decide

end AustrianLawLean.KtnProstG.Betrieb
