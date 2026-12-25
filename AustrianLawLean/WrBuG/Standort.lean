import AustrianLawLean.WrBuG.Betrieb

/-!
# Wiener Buschenschankgesetz: Heurigengebiete, Feste, zusätzlicher Standort und Nachbarschutz (§§ 4, 5, 7 WrBuG)

Quelle: RIS, Landesrecht konsolidiert Wien, Fassung vom 25. Dezember 2026, Gesetzesnummer 20000297:
§ 4 (`LWI40016048`, seit 1. 4. 2023), § 5 (`LWI40005439`, seit 25. 10. 2013), § 7 (`LWI40013321`, seit 19. 2. 2019).

§ 4 Abs 1: „Der Buschenschank darf nur in einem Heurigengebiet (Abs. 4) und -unbeschadet der Abs. 2, 3a und 3e - nur
im Betriebsstandort oder auf anderen Betriebsflächen ausgeübt werden, wenn diese zum landwirtschaftlichen Betrieb des
Buschenschenkers gehören.“
§ 4 Abs 3c: „Die vorübergehende Ausübung des Buschenschankes im Sinne des Abs. 3a ohne Anmeldung, entgegen § 5 Abs. 3
oder nach einer Untersagung des Ausschankes gemäß Abs. 3b und 3d oder § 12 Abs. 2 ist verboten.“
§ 4 Abs 3g: „Eine Ausübung des Buschenschankes gemäß Abs. 3e darf nur dann erfolgen, wenn nicht andere einschlägige
Rechtsvorschriften die beabsichtigte Ausübung des Buschenschankes am angegebenen Standort verbieten.“, „Weiters sind
die Vorgaben der Abs. 3b bis 3d sinngemäß anzuwenden.“
§ 4 Abs 3a: „… haben die Buschenschenker spätestens drei Wochen vor Beginn dieser besonderen Gelegenheit beim
Magistrat anzumelden.“
§ 4 Abs 3e: „… zwischen 1. Februar und 30. November an vier Tagen in der Kalenderwoche sowie zusätzlich an Feiertagen
in der Zeit zwischen 8.00 Uhr und 23.00 Uhr …“, „… ausschließlich im Freien auf einer 1.000 m2 nicht übersteigenden
Fläche ausgeübt werden.“
§ 5 Abs 1: „Der Buschenschank darf zur gleichen Zeit - ausgenommen in den Fällen des § 4 Abs. 3a und 3e - nur in einem
Standort ausgeübt werden.“
§ 7 Abs 4: „Wenn die Nachbarschaft durch die Ausübung eines Buschenschankes wiederholt in unzumutbarer Weise
belästigt wurde, kann der Magistrat im Einzelfall einen späteren Beginn oder ein früheres Ende der Ausschankzeit
vorschreiben.“

## Rechtsprechung

Abgefragt am 25. Dezember 2026: VwGH nach der Norm „BuschenschankG Wr“ (17 Treffer, alle angesehen). Zu § 7 Abs 4,
ergangen vor der heutigen Fassung:
* VwGH 19. 6. 1996, 95/01/0233 (ECLI:AT:VWGH:1996:1995010233.X01): Eine schon eingetretene Erkrankung des Nachbarn ist
  nicht Voraussetzung der Unzumutbarkeit.
* VwGH 19. 6. 1996, 95/01/0233 (ECLI:AT:VWGH:1996:1995010233.X05): Die Belästigung auch nur eines einzigen Nachbarn
  rechtfertigt die Vorschreibung.
* VwGH 17. 9. 1986, 84/01/0032 (ECLI:AT:VWGH:1986:1984010032.X01): Eine nicht befristete Beschränkung der
  Ausschankzeit gilt grundsätzlich über das Ausschankjahr hinaus bis zu ihrem Widerruf.
Zu § 4 Abs 4: VwGH 10. 4. 1984, 83/04/0295 (ECLI:AT:VWGH:1984:1983040295.X05) betrifft das Gewerberecht.

## Lesarten

* **Heurigengebiet (§ 4 Abs 4).** Nur der 19. Bezirk zählt ganz. In den anderen genannten Bezirken sind es Teile
  (Katastralgemeinden oder Gebiete westlich der Verbindungsbahn); ob eine Lage dazugehört, ist Eingabe.
* **‚Vier Tage in der Kalenderwoche‘ (§ 4 Abs 3e).** Feiertage (nach dem ARG) zählen nicht zu den vier Tagen.
* **Zeiten.** Beide Grenzen (8.00 und 23.00 Uhr) sind eingeschlossen; der Wortlaut sagt dazu nichts.
* **Abs 3c im Weingarten (§ 4 Abs 3g Satz 3).** Das Modell liest die sinngemäße Anwendung so: Ohne rechtzeitige Anmeldung
  und nach einer Untersagung ist der Ausschank verboten.
* **Befugnis (§ 7 Abs 4).** „kann“ gibt keine Pflicht; das Ergebnis heißt nur, ob die Vorschreibung offensteht.

## Geltungsbeginn

Jede Funktion, deren Antwort von der Fassung abhängt, nimmt einen Stichtag oder Ereignistag und gibt vor dem Inkrafttreten der angewendeten Fassung `none`.

## Befunde

* **Vier Tage plus Feiertage.** In einer Woche mit Feiertag kann der zusätzliche Standort an mehr als vier Tagen offen
  sein (`fuenf_tage_mit_feiertag`).

## Nicht modelliert

* § 4 Abs 2 (Ersatzräume) außer der Voraussetzung des Mangels, Abs 3 (bau-, gesundheits- und feuerpolizeiliche
  Anforderungen), die weiteren Voraussetzungen des Abs 3a (besondere Gelegenheit in einem Heurigengebiet, nur für deren
  Dauer, Inhalt der Anmeldung), Abs 3b und 3d (wann der Magistrat untersagen muss; die Untersagung ist Eingabe), Abs 3f
  (Inhalt der Anmeldung). Die Speisen im Weingarten (§ 4 Abs 3e Satz 2) und die allgemeinen Voraussetzungen des
  Buschenschankrechts (§§ 2, 3) sind nicht Teil von `weingartenNachAbs3eZulaessig`.
* Das Verhältnis der Buschenschank zur Gewerbeordnung 1994 (außer der Ausnahme des § 4 Abs 1 Satz 3).
* § 7 Abs 1 und 2 (Verordnung, siehe `WrBuG.Ausschank`; Verlängerung im Einzelfall), Abs 3 (Schließen, Gäste),
  Abs 4a, 4b und 4d (wer Nachbar ist, Maßstab, Widerruf).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 4, 5, 7 WrBuG | `fuenf_tage_mit_feiertag`, `standort_grenzen`

namespace AustrianLawLean.WrBuG

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Buschenschank

/-! ## Heurigengebiete und Standort (§ 4 Abs 1, 2 und 4, § 5 Abs 1) -/

/-- § 4 Abs 4: Liegt die Lage in einem Heurigengebiet? `imTeilgebiet` sagt, ob sie in dem im Gesetz genannten Teil des
    Bezirks liegt; der 19. Bezirk zählt ganz. -/
def heurigengebiet (stichtag : Datum) (bezirk : Nat) (imTeilgebiet : Wertung := .offen) : Option Wertung :=
  abFassung ⟨2023, 4, 1⟩ stichtag
    (if bezirk = 19 then .ja
     else if bezirk ∈ [10, 16, 17, 18, 21, 22, 23] then imTeilgebiet else .nein)

/-- Die Räume oder Flächen des Regelstandortes. -/
structure Raeume where
  /-- Betriebsstandort oder andere zum landwirtschaftlichen Betrieb gehörende Fläche (Abs 1 Satz 1). -/
  betrieblich : Bool
  /-- Es wird nachgewiesen, dass eigene geeignete Betriebsräume nicht zur Verfügung stehen (Abs 2). -/
  eigeneRaeumeFehlen : Bool
  /-- Die Räume dienen anderen als landwirtschaftlichen Erwerbszwecken (Abs 1 Satz 2). -/
  andereErwerbszwecke : Wertung := .offen
  /-- Sie lassen im äußeren Erscheinungsbild einen gewerblichen, insbesondere gastgewerblichen Betrieb annehmen. -/
  gewerblichesBild : Wertung := .offen
  /-- Ausnahme des Abs 1 Satz 3: gleichzeitig ausgeübtes Gastgewerbe der dort genannten Arten, als Heurigenbuffet. -/
  heurigenbuffetAusnahme : Bool

/-- § 4 Abs 1 und 2: Regelstandort: im Heurigengebiet und im Betriebsstandort oder auf betriebseigenen Flächen (oder,
    bei nachgewiesenem Fehlen eigener Räume, in anderen Räumen eines Heurigengebiets), und nicht in Räumen, die anderen
    als landwirtschaftlichen Erwerbszwecken dienen und gewerblich wirken, außer beim Heurigenbuffet nach Satz 3. Geprüft ist
    die Lage; die Anforderungen an die Räume nach Abs 3 und die §§ 2 und 3 sind nicht geprüft. -/
def regelstandortLageZulaessig (stichtag : Datum) (imGebiet : Wertung) (r : Raeume) : Option Wertung :=
  abFassung ⟨2023, 4, 1⟩ stichtag
    (Wertung.und (Wertung.und imGebiet (Wertung.ofBool (r.betrieblich || r.eigeneRaeumeFehlen)))
      (Wertung.oder (Wertung.ofBool r.heurigenbuffetAusnahme)
        (Wertung.nicht (Wertung.und r.andereErwerbszwecke r.gewerblichesBild))))

/-- § 5 Abs 1: Ist ein zweiter gleichzeitiger Standort vom Gebot „nur in einem Standort“ ausgenommen? Nur in den Fällen
    des § 4 Abs 3a (Feste) und 3e (Weingarten); ob dort die übrigen Voraussetzungen vorliegen, prüft das nicht. -/
def gleichzeitigerStandortAusgenommen (stichtag : Datum) (fest weingarten : Bool) : Option Bool :=
  abFassung ⟨2013, 10, 25⟩ stichtag (fest || weingarten)

/-! ## Feste (§ 4 Abs 3a) -/

/-- § 4 Abs 3a: Anmeldung spätestens drei Wochen (21 Tage) vor Beginn der besonderen Gelegenheit, mit offener Lesart an
    freien Tagen. -/
def festAnmeldungRechtzeitig (beginn anmeldung : Datum) : Option Wertung :=
  abFassung ⟨2023, 4, 1⟩ beginn (rueckwaertsRechtzeitig beginn 21 anmeldung)

/-! ## Zusätzlicher Standort im Weingarten (§ 4 Abs 3e) -/

/-- § 4 Abs 3e: Datum zwischen 1. Februar und 30. November (beide eingeschlossen)? -/
def inSaison (tag : Datum) : Bool := decide (2 ≤ tag.monat) && decide (tag.monat ≤ 11)

/-- § 4 Abs 3e: Ausschank am `tag` zur Minute `t`
    (seit Mitternacht) auf `flaecheQm` Quadratmetern. -/
structure Weingartenausschank where
  tag : Datum
  t : Nat
  flaecheQm : Nat
  imFreien : Bool
  eigenerWeinOderObstgarten : Bool
  /-- Beginn des Ausschankes (§ 4 Abs 3e Satz 3). -/
  beginn : Datum
  /-- Tag der Anmeldung beim Magistrat. -/
  anmeldung : Datum
  /-- Die übrigen Ausschanktage derselben Kalenderwoche. -/
  weitereTage : List Datum
  /-- Der Magistrat hat den Ausschank untersagt (§ 4 Abs 3g Satz 3 mit Abs 3c). -/
  untersagt : Bool
  imHeurigengebiet : Wertung := .offen
  /-- § 4 Abs 3g: Keine andere einschlägige Rechtsvorschrift verbietet den Ausschank an diesem Standort. -/
  keinAnderesVerbot : Wertung := .offen
  deriving Repr, DecidableEq

/-- § 4 Abs 3e letzter Satz: Anmeldung spätestens drei Wochen vor Beginn. -/
def weingartenAnmeldungRechtzeitig (beginn anmeldung : Datum) : Option Wertung :=
  abFassung ⟨2023, 4, 1⟩ beginn (rueckwaertsRechtzeitig beginn 21 anmeldung)

/-- § 4 Abs 3e: Sind die Ausschanktage einer Kalenderwoche zulässig? Höchstens vier Tage, die keine Feiertage sind.
    Doppelt genannte Tage zählen einmal. Liegen die Tage nicht in derselben Kalenderwoche (Montag bis Sonntag) oder vor
    dem Jahr 2000, rechnet das Modell nicht (`none`). -/
def wochentageZulaessig (stichtag : Datum) (tage : List Datum) : Option Bool :=
  if stichtag.jahr < 2000 ∨ tage.any (fun d => decide (d.jahr < 2000)) then none
  else if (tage.map fun d => d.toTag - d.wochentag).eraseDups.length > 1 then none
  else abFassung ⟨2023, 4, 1⟩ stichtag
    (decide ((tage.eraseDups.filter fun d => !(ARG.Feiertage.istFeiertag d)).length ≤ 4))

/-- § 4 Abs 3e erster und dritter Satz und Abs 3g Satz 1 und 3: Standort, Saison, Uhrzeit, Fläche, Wochentage,
    Anmeldung, Untersagung und kein Verbot anderer Vorschriften. Die Voraussetzungen der §§ 2 und 3 sind nicht geprüft.
    `none` vor dem 1. April 2023 und wenn die Ausschanktage nicht in einer Kalenderwoche liegen. -/
def weingartenNachAbs3eZulaessig (a : Weingartenausschank) : Option Wertung :=
  match weingartenAnmeldungRechtzeitig a.beginn a.anmeldung, wochentageZulaessig a.tag (a.tag :: a.weitereTage) with
  | some angemeldet, some tageOk =>
    abFassung ⟨2023, 4, 1⟩ a.tag
      (Wertung.und (Wertung.und a.imHeurigengebiet a.keinAnderesVerbot)
        (Wertung.und angemeldet (Wertung.ofBool
          (tageOk && !a.untersagt && inSaison a.tag && decide (uhr 8 0 ≤ a.t) && decide (a.t ≤ uhr 23 0) &&
            decide (a.flaecheQm ≤ 1000) && a.imFreien && a.eigenerWeinOderObstgarten))))
  | _, _ => none

/-! ## Nachbarschutz (§ 7 Abs 4) -/

/-- § 7 Abs 4 und 4c: Steht dem Magistrat die Vorschreibung eines späteren Beginns oder früheren Endes offen? Es
    braucht mindestens einen betroffenen Nachbarn (VwGH 95/01/0233), wiederholte Belästigung und Unzumutbarkeit.
    Zugunsten erst nach Errichtung des Buschenschankes zugezogener Nachbarn (`spaeterZugezogen`) nur, soweit es zur
    Vermeidung einer Gefährdung des Lebens oder der Gesundheit notwendig ist. -/
def vorschreibungOffensteht (stichtag : Datum) (betroffeneNachbarn : Nat) (wiederholt spaeterZugezogen : Bool)
    (unzumutbar : Wertung := .offen) (gesundheitsschutzNoetig : Wertung := .offen) : Option Wertung :=
  abFassung ⟨2019, 2, 19⟩ stichtag
    (Wertung.und (Wertung.und (Wertung.ofBool (decide (1 ≤ betroffeneNachbarn) && wiederholt)) unzumutbar)
      (if spaeterZugezogen then gesundheitsschutzNoetig else .ja))

/-! ## Sätze und Beispiele -/

/-- § 4 Abs 4: Der 19. Bezirk ganz, der 1. gar nicht, die übrigen genannten nach Lage. -/
theorem standort_grenzen : heurigengebiet ⟨2026, 6, 1⟩ 19 .nein = some .ja ∧
    heurigengebiet ⟨2026, 6, 1⟩ 1 .ja = some .nein ∧ heurigengebiet ⟨2026, 6, 1⟩ 21 = some .offen ∧
    heurigengebiet ⟨2026, 6, 1⟩ 10 .ja = some .ja ∧ heurigengebiet ⟨2023, 3, 31⟩ 19 = none ∧
    regelstandortLageZulaessig ⟨2026, 6, 1⟩ .ja { betrieblich := false, eigeneRaeumeFehlen := false, andereErwerbszwecke := .nein, heurigenbuffetAusnahme := false } = some .nein ∧
    regelstandortLageZulaessig ⟨2026, 6, 1⟩ .ja
      { betrieblich := false, eigeneRaeumeFehlen := true, andereErwerbszwecke := .nein, heurigenbuffetAusnahme := false } = some .ja ∧
    regelstandortLageZulaessig ⟨2026, 6, 1⟩ .nein { betrieblich := true, eigeneRaeumeFehlen := false, andereErwerbszwecke := .nein, heurigenbuffetAusnahme := false } = some .nein ∧
    regelstandortLageZulaessig ⟨2026, 6, 1⟩ .ja
      { betrieblich := true, eigeneRaeumeFehlen := false, andereErwerbszwecke := .ja, gewerblichesBild := .ja, heurigenbuffetAusnahme := false } = some .nein ∧
    regelstandortLageZulaessig ⟨2026, 6, 1⟩ .ja
      { betrieblich := true, eigeneRaeumeFehlen := false, andereErwerbszwecke := .ja, gewerblichesBild := .ja, heurigenbuffetAusnahme := true }
      = some .ja ∧
    regelstandortLageZulaessig ⟨2026, 6, 1⟩ .ja
      { betrieblich := true, eigeneRaeumeFehlen := false, andereErwerbszwecke := .ja, gewerblichesBild := .nein, heurigenbuffetAusnahme := false } = some .ja ∧
    regelstandortLageZulaessig ⟨2026, 6, 1⟩ .ja { betrieblich := true, eigeneRaeumeFehlen := false, heurigenbuffetAusnahme := false } = some .offen ∧
    gleichzeitigerStandortAusgenommen ⟨2026, 6, 1⟩ false false = some false ∧
    gleichzeitigerStandortAusgenommen ⟨2026, 6, 1⟩ false true = some true := by decide

/-- § 4 Abs 3a: Fest ab Samstag, 4. Juli 2026: spätestens am Samstag, 13. Juni; der vorangehende Werktag ist Freitag,
    der 12. Juni. -/
theorem fest_frist_grenzen : festAnmeldungRechtzeitig ⟨2026, 7, 4⟩ ⟨2026, 6, 12⟩ = some .ja ∧
    festAnmeldungRechtzeitig ⟨2026, 7, 4⟩ ⟨2026, 6, 13⟩ = some .offen ∧
    festAnmeldungRechtzeitig ⟨2026, 7, 4⟩ ⟨2026, 6, 14⟩ = some .nein ∧
    weingartenAnmeldungRechtzeitig ⟨2023, 3, 31⟩ ⟨2023, 3, 1⟩ = none := by decide +kernel

/-- Ein Ausschank an einem Freitag in der Saison, rechtzeitig angemeldet. -/
def musterWeingarten : Weingartenausschank :=
  { tag := ⟨2026, 5, 8⟩, t := uhr 12 0, flaecheQm := 100, imFreien := true, eigenerWeinOderObstgarten := true,
    beginn := ⟨2026, 5, 8⟩, anmeldung := ⟨2026, 4, 1⟩, weitereTage := [], untersagt := false, imHeurigengebiet := .ja,
    keinAnderesVerbot := .ja }

/-- § 4 Abs 3e und 3g: Saison 1. Februar bis 30. November, 8 bis 23 Uhr, höchstens 1 000 m², höchstens vier Tage,
    drei Wochen vorher angemeldet, nicht untersagt. -/
theorem weingarten_grenzen :
    weingartenNachAbs3eZulaessig musterWeingarten = some .ja ∧
    weingartenNachAbs3eZulaessig { musterWeingarten with tag := ⟨2026, 2, 1⟩, t := uhr 8 0, flaecheQm := 1000 } = some .ja ∧
    weingartenNachAbs3eZulaessig { musterWeingarten with tag := ⟨2026, 1, 31⟩ } = some .nein ∧
    weingartenNachAbs3eZulaessig { musterWeingarten with tag := ⟨2026, 11, 30⟩, t := uhr 23 0 } = some .ja ∧
    weingartenNachAbs3eZulaessig { musterWeingarten with tag := ⟨2026, 12, 1⟩ } = some .nein ∧
    weingartenNachAbs3eZulaessig { musterWeingarten with t := uhr 7 59 } = some .nein ∧
    weingartenNachAbs3eZulaessig { musterWeingarten with t := uhr 23 1 } = some .nein ∧
    weingartenNachAbs3eZulaessig { musterWeingarten with flaecheQm := 1001 } = some .nein ∧
    weingartenNachAbs3eZulaessig { musterWeingarten with imFreien := false } = some .nein ∧
    weingartenNachAbs3eZulaessig { musterWeingarten with eigenerWeinOderObstgarten := false } = some .nein ∧
    weingartenNachAbs3eZulaessig { musterWeingarten with untersagt := true } = some .nein ∧
    weingartenNachAbs3eZulaessig { musterWeingarten with anmeldung := ⟨2026, 4, 20⟩ } = some .nein ∧
    weingartenNachAbs3eZulaessig { musterWeingarten with keinAnderesVerbot := .nein } = some .nein ∧
    weingartenNachAbs3eZulaessig { musterWeingarten with keinAnderesVerbot := .offen } = some .offen ∧
    weingartenNachAbs3eZulaessig { musterWeingarten with imHeurigengebiet := .offen } = some .offen ∧
    weingartenNachAbs3eZulaessig
      { musterWeingarten with weitereTage := [⟨2026, 5, 4⟩, ⟨2026, 5, 5⟩, ⟨2026, 5, 6⟩, ⟨2026, 5, 7⟩] } = some .nein ∧
    weingartenNachAbs3eZulaessig { musterWeingarten with weitereTage := [⟨2026, 5, 15⟩] } = none ∧
    weingartenNachAbs3eZulaessig { musterWeingarten with beginn := ⟨2023, 3, 31⟩ } = none := by decide +kernel

/-- § 4 Abs 3e: In der Woche mit Fronleichnam (4. Juni 2026) sind Montag bis Freitag, also fünf Tage, zulässig; ohne
    Feiertag (Woche ab 8. Juni) sind fünf zu viel. -/
theorem fuenf_tage_mit_feiertag :
    wochentageZulaessig ⟨2026, 6, 1⟩ [⟨2026, 6, 1⟩, ⟨2026, 6, 2⟩, ⟨2026, 6, 3⟩, ⟨2026, 6, 4⟩, ⟨2026, 6, 5⟩] = some true ∧
    wochentageZulaessig ⟨2026, 6, 8⟩ [⟨2026, 6, 8⟩, ⟨2026, 6, 9⟩, ⟨2026, 6, 10⟩, ⟨2026, 6, 11⟩, ⟨2026, 6, 12⟩] = some false ∧
    wochentageZulaessig ⟨2026, 6, 8⟩ [⟨2026, 6, 8⟩, ⟨2026, 6, 9⟩, ⟨2026, 6, 10⟩, ⟨2026, 6, 11⟩, ⟨2026, 6, 11⟩] = some true ∧
    wochentageZulaessig ⟨2026, 6, 8⟩ [⟨2026, 6, 8⟩, ⟨2026, 6, 15⟩] = none := by decide +kernel

/-- § 7 Abs 4 und 4c: Ein Nachbar genügt; ohne Wiederholung oder ohne Nachbar steht nichts offen; bei später
    Zugezogenen nur zum Schutz von Leben und Gesundheit. -/
theorem nachbarschutz : vorschreibungOffensteht ⟨2026, 1, 1⟩ 1 true false .ja = some .ja ∧
    vorschreibungOffensteht ⟨2026, 1, 1⟩ 0 true false .ja = some .nein ∧
    vorschreibungOffensteht ⟨2026, 1, 1⟩ 5 false false .ja = some .nein ∧
    vorschreibungOffensteht ⟨2026, 1, 1⟩ 1 true false = some .offen ∧
    vorschreibungOffensteht ⟨2026, 1, 1⟩ 1 true true .ja .nein = some .nein ∧
    vorschreibungOffensteht ⟨2026, 1, 1⟩ 1 true true .ja .ja = some .ja ∧
    vorschreibungOffensteht ⟨2026, 1, 1⟩ 1 true true .ja = some .offen ∧
    vorschreibungOffensteht ⟨2019, 2, 18⟩ 1 true false .ja = none := by decide

/-! Grenztage der Fassungen. -/

example : regelstandortLageZulaessig ⟨2023, 3, 31⟩ .ja ⟨true, false, .nein, .nein, false⟩ = none ∧
    regelstandortLageZulaessig ⟨2023, 4, 1⟩ .ja ⟨true, false, .nein, .nein, false⟩ = some .ja := by decide

example : weingartenNachAbs3eZulaessig { musterWeingarten with anmeldung := ⟨2026, 4, 17⟩ } = some .ja ∧
    weingartenNachAbs3eZulaessig { musterWeingarten with anmeldung := ⟨2026, 4, 18⟩ } = some .nein ∧
    weingartenNachAbs3eZulaessig
      { musterWeingarten with tag := ⟨2023, 4, 1⟩, beginn := ⟨2023, 4, 1⟩, anmeldung := ⟨2023, 3, 1⟩ } = some .ja ∧
    weingartenNachAbs3eZulaessig
      { musterWeingarten with tag := ⟨2023, 3, 31⟩, beginn := ⟨2023, 4, 1⟩, anmeldung := ⟨2023, 3, 1⟩ } = none := by
  decide +kernel

end AustrianLawLean.WrBuG
