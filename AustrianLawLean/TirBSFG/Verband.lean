import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.GrundverkehrFrist

/-!
# Tiroler Bergsportführerverband: Mitgliedschaft, Beschlüsse, Organe und Amtsdauer (§§ 26, 29 bis 33)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Tiroler Landesrecht, Stand 29. Dezember 2026 (Gesetzesnummer 10000261). Modelliert: § 26 (`LTI40046090`, ab 3. Juli
2021), § 29 (`LTI40046092`, ab 3. Juli 2021), § 30 (`LTI40051524`, ab 16. November 2024), § 31 (`LTI40034890`, ab 1. Jänner 2014),
§ 32 (`LTI40029012`, ab 21. Jänner 1998), § 33 (`LTI40029013`, ab 21. Jänner 1998).
(CC BY 4.0)

Zitate (wörtlich):
* **§ 26 Abs 3** (Ende): „Die Mitgliedschaft endet im Fall der lit. a mit dem Erlöschen der jeweiligen Befugnis und im Fall der lit. b
  mit dem Ende der jeweiligen Tätigkeit.“
* **§ 26 Abs 4**: „denen die Befugnis wegen des Verlustes der körperlichen Eignung entzogen wurde oder die auf die Befugnis
  verzichtet haben, können auf ihren Antrag als freiwillige Mitglieder in den Tiroler Bergsportführerverband aufgenommen werden.“
* **§ 26 Abs 7**: „Die freiwilligen Mitglieder und die Ehrenmitglieder haben in der Landesversammlung kein Stimmrecht. Sie sind bei
  der Wahl der Organe des Tiroler Bergsportführerverbandes weder wahlberechtigt noch wählbar.“
* **§ 29 Abs 4**: „Die Landesversammlung ist unabhängig von der Anzahl der anwesenden Mitglieder beschlussfähig, wenn die
  Einberufung aller Mitglieder ordnungsgemäß erfolgt ist. Zu einem Beschluss der Landesversammlung ist die einfache Mehrheit der
  abgegebenen Stimmen erforderlich. Stimmenthaltungen und die Abgabe eines leeren Stimmzettels gelten als nicht abgegebene
  Stimmen. Bei Stimmengleichheit gilt ein Antrag als abgelehnt.“
* **§ 30 Abs 5** (Anfang): „Der Landesausschuß ist beschlußfähig, wenn der Präsident oder der Vizepräsident und mindestens acht
  weitere Mitglieder oder Ersatzmitglieder anwesend sind.“
* **§ 30 Abs 6** (Umlauf): „Erfolgt keine Stimmabgabe binnen offener Frist, so gilt dies als Ablehnung.“
* **§ 31 Abs 1**: „Zum Präsidenten und zum Vizepräsidenten dürfen nur Berg- und Schiführer gewählt werden.“
* **§ 32 Abs 4**: „Die Rechnungsprüfer dürfen nicht Mitglieder des Landesausschusses sein.“
* **§ 33 Abs 2**: „Das Amt eines Mitgliedes des Landesausschusses, des Präsidenten oder des Vizepräsidenten endet durch Tod,
  Verlust der Mitgliedschaft zum Tiroler Bergsportführerverband, Verzicht oder Enthebung. Das Amt eines Rechnungsprüfers endet
  durch Tod, Verlust der Mitgliedschaft zum Tiroler Bergsportführerverband oder Verzicht.“
* **§ 33 Abs 3** (Wirksamkeit): „Er wird eine Woche nach dem Einlangen der Verzichtserklärung bei der Geschäftsstelle des Tiroler
  Bergsportführerverbandes unwiderruflich und, sofern in der Verzichtserklärung nicht ein späterer Zeitpunkt dafür angegeben
  ist, wirksam.“

## Annahmen und Lesarten

1. **Umlaufbeschluss (§ 30 Abs 6)**: Der Text sagt, dass keine Stimmabgabe als Ablehnung gilt. Damit zählt ein Nichtstimmender wie
   eine Gegenstimme, anders als eine Enthaltung in der Sitzung (Abs 5). Wird im Umlauf ausdrücklich eine Enthaltung abgegeben,
   gilt sie nach Abs 5 als nicht abgegeben (Lesart: Abs 5 gilt auch im Umlauf). Ob auch das Quorum des Abs 5 im Umlauf
   gilt, sagt der Text nicht; `umlaufAngenommen` beantwortet nur Dringlichkeit und Mehrheit.
2. **Quorum (§ 30 Abs 5)**: ‚Der Präsident oder der Vizepräsident und mindestens acht weitere‘: Sind beide anwesend, zählt einer
   als ‚der … oder‘, der andere zu den acht weiteren (Lesart; Gegenlesart: keiner von beiden zählt zu den weiteren).
3. **Beschlüsse der Landesversammlung bei nicht ordnungsgemäßer Einberufung**: Der Text sagt nur, wann sie unabhängig von der Zahl
   beschlussfähig ist; fehlt die ordnungsgemäße Einberufung, ist die Beschlussfähigkeit `offen`.
4. **Zusammensetzung (§ 30 Abs 1)**: Jede der vier Berufsgruppen braucht mindestens ein Mitglied, das ihr angehört; ein Mitglied
   kann mehreren angehören und dann mehrere Gruppen vertreten (Lesart).
5. **Verzicht (§ 33 Abs 3)**: Bis die Woche um ist, ist der Verzicht noch nicht unwiderruflich. Ob ihr Ende an einem freien Tag auf
   den nächsten Werktag rückt, sagt der Text nicht: Dann gibt es kein Datum (`none`), außer die Erklärung nennt einen Zeitpunkt
   nach dem spätesten möglichen Ende. Ein früherer Zeitpunkt als der Ablauf der Woche wird nicht übernommen.
6. **Amtsdauer (§ 33 Abs 1)**: Fünf Jahre ab der Wahl; die Organe führen die Geschäfte weiter, bis die neuen gewählt sind.

## Befunde

* Im Umlaufweg zählt Schweigen als Ablehnung, in der Sitzung zählt eine Enthaltung nicht: Derselbe Antrag kann verschieden
  ausgehen (`umlauf_schweigen_lehnt_ab`).
* Ob ein offener Mitgliedsbeitrag den Versicherungsschutz und damit die Befugnis kostet, hängt am Versicherungsvertrag: Einmal blieb
  er bestehen (LVwG-2023/29/0988-7), einmal nicht, bis nachgezahlt war (LVwG-2025/41/0722-2).
* § 33 Abs 2 nennt die Enthebung für Rechnungsprüfer nicht; ob sie dennoch möglich ist, bleibt offen (`enthebung_rechnungspruefer_offen`).

## Geltungsbeginn

Die Mitgliedschaft (§ 26) wird für Stichtage ab 3. Juli 2021 beantwortet, Quorum und Umlaufbeschluss (§ 30) ab 16. November 2024,
davor `none` (die früheren Fassungen sind nicht gelesen). Die §§ 29, 31 bis 33 werden ohne Stichtag in der genannten Fassung
beantwortet; die Fristenrechnung des § 33 Abs 3 beginnt 2000.

## Rechtsprechung

LVwG Tirol 10. 5. 2023, LVwG-2023/29/0988-7, ECLI:AT:LVWGTI:2023:LVwG.2023.29.0988.7: Der Mitgliedsbeitrag (§ 26 Abs 6) war seit
2018 nicht bezahlt; der Entzug wegen fehlender Haftpflichtversicherung wurde aufgehoben, weil die bloße Nichtzahlung bei dem
damaligen Versicherungsvertrag den Versicherungsschutz nicht entfallen ließ, solange das Mitglied dem Versicherer namentlich
genannt war. Das hängt am Versicherungsvertrag. Modelliert in `versicherungsschutz`: sicher ist nur, was das Gericht
entschieden hat (genannt: versichert); sonst `offen`.

LVwG Tirol 28. 4. 2025, LVwG-2025/41/0722-2, ECLI:AT:LVWGTI:2025:LVwG.2025.41.0722.2: Eine Bergwanderführerin zahlte den
Beitrag nicht und wurde aus der Gruppenversicherung des Verbands genommen (der Versicherer teilte das Erlöschen des Schutzes mit);
die Befugnis wurde deshalb entzogen. Nach Nachzahlung war der Schutz wieder aufrecht, und das Gericht hob die Entziehung auf, weil
es auf den Stand im Entscheidungszeitpunkt ankommt. Ein offener Beitrag kann also den Schutz und damit die Befugnis kosten.

## Nicht modelliert

* **§§ 27, 28, 34**: Aufgaben, Organe, Satzungsinhalt. **§ 29 Abs 1 bis 3**: Zusammensetzung, Einberufung mindestens jährlich
  und Zuständigkeit der Landesversammlung. **§ 30 Abs 3, 4 und 7**: Videokonferenz, Zuständigkeit, Enthebung durch die
  Landesversammlung. **§ 31 Abs 2 bis 5**: Aufgaben, Vertretung und Enthebung des Präsidenten.
* **§ 26 Abs 5 und 6**: Ehrenmitglieder, Höhe der Beiträge (Beschluss der Landesversammlung).
* **§ 35 Abs 6 lit c**: Der Ausschluss als Disziplinarstrafe beendet oder unterbricht die Mitgliedschaft; `ordentlichAlsBefugter`
  und `ordentlichAlsAnwaerter` berücksichtigen ihn nicht.

Keine Rechtsauskunft. Siehe README.

## Stellen ohne eigene Rechnung

@nicht-modelliert 10000261/p30@LTI40051524/abs1/satz4: Vertretung durch Ersatzmitglieder
@nicht-modelliert 10000261/p31@LTI40034890/abs1/satz4: Vertretung durch den Vizepräsidenten
@nicht-modelliert 10000261/p26@LTI40046090/abs2/satz1-2: Körperschaft und Sitz
@nicht-modelliert 10000261/p26@LTI40046090/abs5: Ernennung von Ehrenmitgliedern
@nicht-modelliert 10000261/p26@LTI40046090/abs6/satz1-2: Beitragspflicht ohne eigene Rechnung, die Höhe wird beschlossen
@nicht-modelliert 10000261/p29@LTI40046092/abs1: Zusammensetzung aus allen Mitgliedern
@nicht-modelliert 10000261/p29@LTI40046092/abs2: Einberufung nach Bedarf, mindestens jährlich
@nicht-modelliert 10000261/p29@LTI40046092/abs3: Zuständigkeiten
@nicht-modelliert 10000261/p30@LTI40051524/abs3: Videokonferenz
@nicht-modelliert 10000261/p30@LTI40051524/abs4: Zuständigkeit
@nicht-modelliert 10000261/p30@LTI40051524/abs6/satz2-3: Form und Weg der Stimmabgabe
@nicht-modelliert 10000261/p30@LTI40051524/abs6/satz5: Mitteilung des Ergebnisses
@nicht-modelliert 10000261/p30@LTI40051524/abs7: Enthebung durch die Landesversammlung
@nicht-modelliert 10000261/p31@LTI40034890/abs2: Aufgaben
@nicht-modelliert 10000261/p31@LTI40034890/abs3/satz1-2: Vertretung nach außen und Fertigung
@nicht-modelliert 10000261/p31@LTI40034890/abs4/satz1-2: Enthebung durch die Landesversammlung
@nicht-modelliert 10000261/p31@LTI40034890/abs5/satz1-2: Enthebung durch die Landesregierung
@nicht-modelliert 10000261/p32@LTI40029012/abs2: Prüfaufgabe
@nicht-modelliert 10000261/p32@LTI40029012/abs3: Bericht
@nicht-modelliert 10000261/p26@LTI40046090/abs3/satz1: Einleitungssatz, die Fälle stehen bei den Literae
-/

-- Modultabelle: §§ 26, 29 bis 33 Tiroler Bergsportführergesetz (Verbandsmitgliedschaft, Beschlüsse, Organe) | `umlauf_schweigen_lehnt_ab`, `enthebung_rechnungspruefer_offen`

namespace AustrianLawLean.TirBSFG.Verband

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.GrundverkehrFrist (spaetestesEnde)

/-- Erster Tag der gelesenen Fassung des § 26. -/
def ab26 : Datum := ⟨2021, 7, 3⟩

/-- Erster Tag der gelesenen Fassung des § 30. -/
def ab30 : Datum := ⟨2024, 11, 16⟩

/-! ## Mitgliedschaft (§ 26) -/

/-- Art der Mitgliedschaft. -/
inductive Art where
  /-- Befugte der vier Gruppen und nach § 14 tätige Berg- und Schiführeranwärter (Abs 1). -/
  | ordentlich
  /-- Auf Antrag aufgenommen (Abs 4). -/
  | freiwillig
  /-- Ehrenmitglied (Abs 5). -/
  | ehrenmitglied
  deriving DecidableEq, Repr

/-- § 26 Abs 3 lit a: Ordentliche Mitgliedschaft der Befugten von der Verleihung bis zum Erlöschen. `erloschen` ist der Tag, an dem
die Befugnis erlischt (ab diesem Tag keine Mitgliedschaft mehr, Lesart).

@key 10000261/p26@LTI40046090/abs1
@key 10000261/p26@LTI40046090/abs3/lita
@key 10000261/p26@LTI40046090/abs3/s1 -/
def ordentlichAlsBefugter (verliehen : Datum) (erloschen : Option Datum) (stichtag : Datum) : Option Bool :=
  if stichtag.lt ab26 then none
  else some (verliehen.le stichtag && (match erloschen with
    | none => true
    | some e => stichtag.lt e))

/-- § 26 Abs 3 lit b: Ein Anwärter ist ordentliches Mitglied vom Beginn der Tätigkeit nach § 14 bis zu ihrem Ende (`ende` = erster
Tag ohne Tätigkeit).

@key 10000261/p26@LTI40046090/abs3/litb -/
def ordentlichAlsAnwaerter (beginn : Datum) (ende : Option Datum) (stichtag : Datum) : Option Bool :=
  ordentlichAlsBefugter beginn ende stichtag

/-- Grund, aus dem die Befugnis nicht mehr besteht. -/
inductive Ausscheiden where
  | entzugKoerperlicheEignung
  | verzicht
  | anderes
  deriving DecidableEq, Repr

/-- § 26 Abs 4: Kann die Person auf Antrag als freiwilliges Mitglied aufgenommen werden? `false` heißt: nach diesem Absatz nicht.
`true` heißt nur, dass Abs 4 nicht entgegensteht (‚können … aufgenommen werden‘).

@key 10000261/p26@LTI40046090/abs4 -/
def freiwilligMoeglich (g : Ausscheiden) (antrag : Bool) : Bool :=
  antrag && (g == .entzugKoerperlicheEignung || g == .verzicht)

/-- § 26 Abs 7: In der Landesversammlung stimmberechtigt und bei den Organwahlen wahlberechtigt und wählbar sind nur ordentliche
Mitglieder (für die freiwilligen und die Ehrenmitglieder ausdrücklich ausgeschlossen).

@key 10000261/p26@LTI40046090/abs7/satz1-2 -/
def stimmberechtigt (a : Art) : Bool := a == .ordentlich

/-- LVwG-2023/29/0988-7: Versicherungsschutz trotz offenem Beitrag, ‚aufgrund des vorliegenden Versicherungsvertrages‘.
`genannt` = das Mitglied ist dem Versicherer namentlich als mitversichert genannt; `vertragWieEntschieden` = der Vertrag knüpft den
Schutz so an die Nennung wie der entschiedene. Beides bejaht: versichert (gleich ob der Beitrag bezahlt ist; die Zahlung ist deshalb
keine Eingabe); sonst offen. -/
def versicherungsschutz (genannt : Bool) (vertragWieEntschieden : Wertung) : Wertung :=
  if genannt && vertragWieEntschieden == .ja then .ja else .offen

/-! ## Beschlüsse der Landesversammlung und des Landesausschusses -/

/-- § 29 Abs 4 Satz 1: Die Landesversammlung ist unabhängig von der Zahl der Anwesenden beschlussfähig, wenn alle Mitglieder
ordnungsgemäß einberufen wurden.

@key 10000261/p29@LTI40046092/abs4/satz1 -/
def versammlungBeschlussfaehig (ordnungsgemaess : Bool) : Wertung :=
  if ordnungsgemaess then .ja else .offen

/-- §§ 29 Abs 4, 30 Abs 5: einfache Mehrheit der abgegebenen Stimmen; Enthaltungen und leere Zettel zählen nicht, bei
Gleichstand abgelehnt.

@key 10000261/p29@LTI40046092/abs4/satz2-4
@key 10000261/p30@LTI40051524/abs5/satz2-4 -/
def angenommen (ja nein : Nat) : Bool := nein < ja

/-- § 30 Abs 5 Satz 1: Präsident oder Vizepräsident und mindestens acht weitere. `vorsitz` = Zahl der anwesenden aus Präsident und
Vizepräsident (höchstens zwei), `weitere` = anwesende weitere Mitglieder oder Ersatzmitglieder.

@key 10000261/p30@LTI40051524/abs5/satz1 -/
def ausschussBeschlussfaehig (stichtag : Datum) (vorsitz weitere : Nat) : Option Bool :=
  if stichtag.lt ab30 || 2 < vorsitz then none
  else some (1 ≤ vorsitz && 8 ≤ weitere + (vorsitz - 1))

/-- § 30 Abs 6: Umlaufbeschluss, nur ‚in dringenden Fällen‘ (`dringend`; `nein` heißt: so nicht beschlossen). Wer binnen der Frist nicht stimmt, zählt als Ablehnung. `gefragt` = alle, denen der Antrag
zugeleitet wurde. Unmögliche Zahlen (mehr Stimmen als Gefragte) ergeben `none`.

@key 10000261/p30@LTI40051524/abs6/satz1
@key 10000261/p30@LTI40051524/abs6/satz4 -/
def umlaufAngenommen (stichtag : Datum) (dringend : Wertung) (gefragt ja nein enthalten : Nat) : Option Wertung :=
  if stichtag.lt ab30 || gefragt < ja + nein + enthalten then none
  else some (dringend.und (Wertung.ofBool (angenommen ja (nein + (gefragt - (ja + nein + enthalten))))))

/-- § 30 Abs 2: Der Präsident hat den Landesausschuss binnen zwei Wochen einzuberufen, wenn mindestens vier Mitglieder dies
verlangen. (Die Frist rechnet `Aufsicht.einberufungVerlangtMitglieder`.)

@key 10000261/p30@LTI40051524/abs2 -/
def einberufungsPflicht (verlangende : Nat) : Bool := 4 ≤ verlangende

/-! ## Zusammensetzung und Wählbarkeit -/

/-- Ein Mitglied mit seinen Befugnissen. -/
structure Person where
  berg : Bool
  wander : Bool
  schlucht : Bool
  kletter : Bool

/-- § 30 Abs 1 Satz 1 und 2: 17 Mitglieder, jede der vier Berufsgruppen mindestens einmal vertreten.

@key 10000261/p30@LTI40051524/abs1/satz1-2 -/
def ausschussZulaessig (l : List Person) : Bool :=
  l.length == 17 && l.any (·.berg) && l.any (·.wander) && l.any (·.schlucht) && l.any (·.kletter)

/-- § 30 Abs 1 Satz 3: Für jedes Mitglied ist ein Ersatzmitglied zu wählen.

@key 10000261/p30@LTI40051524/abs1/satz3 -/
def ersatzVollstaendig (mitglieder ersatz : Nat) : Bool := mitglieder ≤ ersatz

/-- § 31 Abs 1 Satz 3: Zum Präsidenten und Vizepräsidenten dürfen nur Berg- und Schiführer gewählt werden; dazu müssen sie dem
Landesausschuss angehören (Satz 1 und 2: ‚aus seiner Mitte‘).

@key 10000261/p31@LTI40034890/abs1/satz1-3 -/
def praesidentWaehlbar (p : Person) (imAusschuss : Bool) : Bool := imAusschuss && p.berg

/-- § 32 Abs 1 und 4, § 26 Abs 7: Rechnungsprüfer aus der Mitte der Landesversammlung, nicht Mitglied des Landesausschusses;
freiwillige und Ehrenmitglieder sind nicht wählbar. `art = none`: kein Mitglied.

@key 10000261/p32@LTI40029012/abs1/satz1-2
@key 10000261/p32@LTI40029012/abs4 -/
def rechnungsprueferWaehlbar (art : Option Art) (imAusschuss : Bool) : Bool :=
  art.any stimmberechtigt && !imAusschuss

/-! ## Amtsdauer (§ 33) -/

/-- Organe, deren Amt § 33 regelt. -/
inductive Organ where
  | ausschussmitglied
  | praesident
  | vizepraesident
  | rechnungspruefer
  deriving DecidableEq, Repr

/-- Gründe für das Ende eines Amtes. -/
inductive Endgrund where
  | tod
  | verlustMitgliedschaft
  | verzicht
  | enthebung
  deriving DecidableEq, Repr

/-- § 33 Abs 2: Welche Gründe beenden das Amt? Die Enthebung nennt Satz 2 für Rechnungsprüfer nicht; das Modell gibt dort
`offen` statt ‚endet nicht‘ (§ 27 Abs 2 lit b spricht allgemein von der Enthebung seiner Organe).

@key 10000261/p33@LTI40029013/abs2/satz1-2 -/
def amtEndet (o : Organ) (g : Endgrund) : Wertung :=
  match o, g with
  | .rechnungspruefer, .enthebung => .offen
  | _, _ => .ja

/-- § 33 Abs 3: Tag, an dem der Verzicht unwiderruflich wird, eine Woche nach dem Einlangen. `none` vor 2000 und wenn der siebte Tag
ein freier Tag ist (ob das Ende dann rückt, ist offen).

@key 10000261/p33@LTI40029013/abs3/satz1-3 -/
def verzichtUnwiderruflich (einlangen : Datum) : Option Datum :=
  if einlangen.lt ⟨2000, 1, 1⟩ then none
  else
    let r := einlangen.plusTage 7
    if spaetestesEnde r = r then some r else none

/-- § 33 Abs 3: Tag, an dem der Verzicht wirkt. Ein in der Erklärung genannter späterer Zeitpunkt gilt; er steht auch dann fest,
wenn das Ende der Woche offen ist, sofern er nach dem spätesten möglichen Ende liegt.

@key 10000261/p33@LTI40029013/abs3/satz3 -/
def verzichtWirksam (einlangen : Datum) (spaeter : Option Datum) : Option Datum :=
  if einlangen.lt ⟨2000, 1, 1⟩ then none
  else match spaeter with
    | some d =>
      if (spaetestesEnde (einlangen.plusTage 7)).lt d then some d
      else (verzichtUnwiderruflich einlangen).map fun u => if u.lt d then d else u
    | none => verzichtUnwiderruflich einlangen

/-- § 33 Abs 4: Nach vorzeitigem Ende ist für Präsident, Vizepräsident und Rechnungsprüfer unverzüglich neu zu wählen; für ein
gewöhnliches Ausschussmitglied nennt der Absatz keine Neuwahl (`false` = von diesem Absatz nicht verlangt).

@key 10000261/p33@LTI40029013/abs4 -/
def neuwahlVerlangt : Organ → Bool
  | .ausschussmitglied => false
  | _ => true

/-- § 33 Abs 1 Satz 1: Ende der Amtsdauer, fünf Jahre nach der Wahl (die Geschäfte sind danach noch weiterzuführen).

@key 10000261/p33@LTI40029013/abs1/satz1 -/
def amtsdauerEnde (wahl : Datum) : Datum := wahl.plusJahre 5

/-- § 33 Abs 1: Ist die Person am `tag` noch im Amt (abgesehen von den Endgründen)? Fünf Jahre ab der Wahl, danach Weiterführen
der Geschäfte, bis die neuen Organe gewählt sind (`neuGewaehlt`).

@key 10000261/p33@LTI40029013/abs1/satz2 -/
def geschaeftsfuehrend (wahl : Datum) (neuGewaehlt : Option Datum) (tag : Datum) : Bool :=
  wahl.le tag && (match neuGewaehlt with
    | none => true
    | some n => tag.lt n)

/-! ## Sätze -/

/-- Verleihung und Erlöschen: am Tag der Verleihung Mitglied, am Tag des Erlöschens nicht mehr. -/
theorem tirbsfg_mitglied_grenzen :
    ordentlichAlsBefugter ⟨2022, 3, 1⟩ (some ⟨2026, 6, 1⟩) ⟨2022, 3, 1⟩ = some true ∧
    ordentlichAlsBefugter ⟨2022, 3, 1⟩ (some ⟨2026, 6, 1⟩) ⟨2022, 2, 28⟩ = some false ∧
    ordentlichAlsBefugter ⟨2022, 3, 1⟩ (some ⟨2026, 6, 1⟩) ⟨2026, 5, 31⟩ = some true ∧
    ordentlichAlsBefugter ⟨2022, 3, 1⟩ (some ⟨2026, 6, 1⟩) ⟨2026, 6, 1⟩ = some false ∧
    ordentlichAlsAnwaerter ⟨2025, 5, 1⟩ none ⟨2025, 4, 30⟩ = some false ∧
    ordentlichAlsAnwaerter ⟨2025, 5, 1⟩ none ⟨2030, 1, 1⟩ = some true ∧
    ordentlichAlsBefugter ⟨2020, 1, 1⟩ none ⟨2021, 7, 2⟩ = none := by
  decide +kernel

/-- Nach Verzicht oder Entzug wegen körperlicher Eignung ist die freiwillige Mitgliedschaft auf Antrag möglich, sonst nicht. -/
theorem freiwillig_nur_zwei_gruende (g : Ausscheiden) :
    freiwilligMoeglich g true = (g != .anderes) := by
  cases g <;> rfl

example : freiwilligMoeglich .verzicht false = false ∧ freiwilligMoeglich .anderes true = false := by decide

theorem stimmrecht_nur_ordentliche :
    stimmberechtigt .ordentlich = true ∧ stimmberechtigt .freiwillig = false ∧ stimmberechtigt .ehrenmitglied = false := by decide

/-- Stimmengleichheit lehnt ab; eine Stimme Überschuss nimmt an. -/
theorem tirbsfg_mehrheit_grenze (n : Nat) : angenommen n n = false ∧ angenommen (n + 1) n = true := by
  simp [angenommen]

example : angenommen 5 4 = true := (tirbsfg_mehrheit_grenze 4).2

/-- Ein Antrag mit 8 Ja und 7 Nein und zwei Schweigenden wird in der Sitzung angenommen (Enthaltungen zählen nicht), im Umlauf
abgelehnt (keine Stimme gilt als Ablehnung). -/
theorem umlauf_schweigen_lehnt_ab :
    angenommen 8 7 = true ∧ umlaufAngenommen ⟨2026, 6, 1⟩ .ja 16 8 7 0 = some .nein ∧
    umlaufAngenommen ⟨2026, 6, 1⟩ .ja 16 8 7 1 = some .ja ∧
    umlaufAngenommen ⟨2026, 6, 1⟩ .nein 16 16 0 0 = some .nein ∧
    umlaufAngenommen ⟨2026, 6, 1⟩ .offen 16 16 0 0 = some .offen := by
  decide +kernel

/-- Haben in einem dringenden Fall alle abgestimmt oder sich enthalten, unterscheidet sich der Umlauf nicht von der Sitzung. -/
theorem umlauf_ohne_schweigen (stichtag : Datum) (hs : stichtag.lt ab30 = false) (gefragt ja nein enthalten : Nat)
    (h : ja + nein + enthalten = gefragt) :
    umlaufAngenommen stichtag .ja gefragt ja nein enthalten = some (Wertung.ofBool (angenommen ja nein)) := by
  unfold umlaufAngenommen
  have h1 : ¬ gefragt < ja + nein + enthalten := by omega
  have h2 : nein + (gefragt - (ja + nein + enthalten)) = nein := by omega
  rw [hs, h2]
  simp only [Bool.false_or, decide_eq_true_eq, h1, ite_false]
  cases angenommen ja nein <;> rfl

example : umlaufAngenommen ⟨2026, 6, 1⟩ .ja 9 5 4 0 = some .ja :=
  umlauf_ohne_schweigen _ (by decide +kernel) 9 5 4 0 (by decide)

example : umlaufAngenommen ⟨2026, 6, 1⟩ .ja 3 2 2 0 = none ∧ umlaufAngenommen ⟨2024, 11, 15⟩ .ja 9 5 4 0 = none := by decide +kernel

/-- Acht weitere neben Präsident oder Vizepräsident; sind beide da, zählt einer zu den acht. -/
theorem quorum_grenze :
    ausschussBeschlussfaehig ⟨2026, 6, 1⟩ 1 8 = some true ∧ ausschussBeschlussfaehig ⟨2026, 6, 1⟩ 1 7 = some false ∧
    ausschussBeschlussfaehig ⟨2026, 6, 1⟩ 2 7 = some true ∧ ausschussBeschlussfaehig ⟨2026, 6, 1⟩ 2 6 = some false ∧
    ausschussBeschlussfaehig ⟨2026, 6, 1⟩ 0 16 = some false ∧ ausschussBeschlussfaehig ⟨2026, 6, 1⟩ 3 8 = none ∧
    ausschussBeschlussfaehig ⟨2024, 11, 15⟩ 1 8 = none := by
  decide +kernel

theorem versammlung_beschlussfaehigkeit :
    versammlungBeschlussfaehig true = .ja ∧ versammlungBeschlussfaehig false = .offen := by decide

theorem vier_verlangen :
    einberufungsPflicht 4 = true ∧ einberufungsPflicht 3 = false := by decide

/-- Siebzehn Berg- und Schiführer ohne Schluchtenführer sind kein zulässiger Ausschuss; mit je einem jeder Gruppe schon. -/
theorem ausschuss_braucht_alle_gruppen :
    ausschussZulaessig (List.replicate 17 ⟨true, false, false, false⟩) = false ∧
    ausschussZulaessig (⟨false, true, true, true⟩ :: List.replicate 16 ⟨true, false, false, false⟩) = true ∧
    ausschussZulaessig (⟨false, true, true, true⟩ :: List.replicate 15 ⟨true, false, false, false⟩) = false := by
  decide

theorem praesident_nur_bergfuehrer :
    praesidentWaehlbar ⟨true, false, false, false⟩ true = true ∧ praesidentWaehlbar ⟨false, true, true, true⟩ true = false ∧
    praesidentWaehlbar ⟨true, false, false, false⟩ false = false ∧
    rechnungsprueferWaehlbar (some .ordentlich) false = true ∧ rechnungsprueferWaehlbar (some .ordentlich) true = false ∧
    rechnungsprueferWaehlbar (some .freiwillig) false = false ∧ rechnungsprueferWaehlbar (some .ehrenmitglied) false = false ∧
    rechnungsprueferWaehlbar none false = false ∧
    ersatzVollstaendig 17 17 = true ∧ ersatzVollstaendig 17 16 = false := by decide

/-- Nur für Rechnungsprüfer nennt die Liste der Endgründe die Enthebung nicht (`offen`); alle anderen Gründe wirken überall. -/
theorem enthebung_rechnungspruefer_offen (o : Organ) (g : Endgrund) :
    amtEndet o g = .offen ↔ o = .rechnungspruefer ∧ g = .enthebung := by
  cases o <;> cases g <;> decide

/-- Eine Woche: am Tag sieben unwiderruflich, ein späterer Zeitpunkt in der Erklärung gilt, ein früherer nicht. Langt die Erklärung
an einem Sonntag ein (1. März 2026), ist auch der siebte Tag ein Sonntag: offen, ein späterer genannter Zeitpunkt gilt trotzdem. -/
theorem verzicht_woche :
    verzichtUnwiderruflich ⟨2026, 3, 2⟩ = some ⟨2026, 3, 9⟩ ∧
    verzichtWirksam ⟨2026, 3, 2⟩ none = some ⟨2026, 3, 9⟩ ∧
    verzichtWirksam ⟨2026, 3, 2⟩ (some ⟨2026, 3, 5⟩) = some ⟨2026, 3, 9⟩ ∧
    verzichtWirksam ⟨2026, 3, 2⟩ (some ⟨2026, 6, 30⟩) = some ⟨2026, 6, 30⟩ ∧
    verzichtWirksam ⟨2026, 3, 1⟩ none = none ∧
    verzichtWirksam ⟨2026, 3, 1⟩ (some ⟨2026, 3, 9⟩) = none ∧
    verzichtWirksam ⟨2026, 3, 1⟩ (some ⟨2026, 6, 30⟩) = some ⟨2026, 6, 30⟩ ∧
    verzichtWirksam ⟨1999, 3, 1⟩ none = none := by
  decide +kernel

/-- Nach vorzeitigem Ende ist außer beim gewöhnlichen Ausschussmitglied neu zu wählen. -/
theorem neuwahl_ausser_mitglied (o : Organ) : neuwahlVerlangt o = (o != .ausschussmitglied) := by
  cases o <;> rfl

/-- Wahl am 1. Mai 2020: Die fünf Jahre enden am 1. Mai 2025. -/
theorem amtsdauer_fuenf_jahre : amtsdauerEnde ⟨2020, 5, 1⟩ = ⟨2025, 5, 1⟩ := by decide +kernel

/-- Nach Ablauf der fünf Jahre führt das Organ die Geschäfte weiter, bis neu gewählt ist. -/
theorem weiterfuehren :
    geschaeftsfuehrend ⟨2020, 5, 1⟩ none ⟨2027, 1, 1⟩ = true ∧
    geschaeftsfuehrend ⟨2020, 5, 1⟩ (some ⟨2026, 6, 1⟩) ⟨2026, 5, 31⟩ = true ∧
    geschaeftsfuehrend ⟨2020, 5, 1⟩ (some ⟨2026, 6, 1⟩) ⟨2026, 6, 1⟩ = false := by
  decide +kernel

/-- Unter dem entschiedenen Vertrag ist versichert, wer namentlich genannt ist, auch bei offenem Beitrag (LVwG-2023/29/0988-7,
ECLI:AT:LVWGTI:2023:LVwG.2023.29.0988.7); ohne Nennung oder bei anderem Vertrag lässt das Modell es offen. -/
theorem genannt_versichert : versicherungsschutz true .ja = .ja ∧ versicherungsschutz false .ja = .offen ∧
    versicherungsschutz true .nein = .offen ∧ versicherungsschutz true .offen = .offen := by decide

end AustrianLawLean.TirBSFG.Verband
