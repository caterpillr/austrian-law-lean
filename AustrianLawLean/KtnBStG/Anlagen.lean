import AustrianLawLean.KtnBStG.Grab

/-!
# Kärntner Bestattungsgesetz: Bestattungsanlagen, Sonderbestattungsanlagen, Särge, Urnen und Entgelt (K-BStG)

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Kärntner Bestattungsgesetz – K-BStG, LGBl. Nr. 61/1971 (Gesetzesnummer 10000046), Fassung vom 28. Dezember
2026, CC BY 4.0. Fassung: § 17 (`LKT40009201`; 1. April 2012 bis 31. Dezember 2013 `LKT40007302`), § 18
(`LKT12000291`), § 19 (`LKT40016613`; 1. April 2012 bis 31. Dezember 2021 `LKT40007303`), § 20 (`LKT40013040`; 1. Jänner
2014 bis 31. Juli 2019 `LKT40009202`), § 21 (`LKT40009203`; `LKT40007305`), § 22 (`LKT40013041`; `LKT40009204`), § 23
(`LKT12000296`), § 23a (`LKT40013042`), § 27 (`LKT40007309`; 1. Jänner 1972 bis 31. März 2012 `LKT12000300`).

**§ 17 Abs 5** Satz 2: „Die Mitgliedschaft in einem Verein begründet keine Zugehörigkeit zu einem berechtigten
Personenkreis im Sinne des ersten Satzes.“ Abs 6 (Auszug): „Verwandte in gerader Linie und Verwandte zweiten, dritten und
vierten Grades in der Seitenlinie,“ und „Verschwägerte in gerader Linie und Verschwägerte zweiten Grades in der
Seitenlinie,“.

**§ 19 Abs 5** Satz 2: „Die Verpflichtung zur Errichtung einer Aufbahrungshalle besteht für den Rechtsträger einer
Bestattungsanlage nicht, wenn im Gebiet der Gemeinde, in welcher sich die Bestattungsanlage befindet oder errichtet werden
soll, eine den Voraussetzungen des ersten Satzes entsprechende Aufbahrungshalle bereits besteht und durch vertragliche
Vereinbarung die Nutzung dieser Aufbahrungshalle sichergestellt ist.“

**§ 20 Abs 7** in der Fassung bis 31. Juli 2019 (`LKT40009202`), Satz 2: „Bei Auflassung einer Bestattungsanlage, in
welcher die letzten Erdbestattungen vor weniger als 20 Jahren vorgenommen wurden, hat der Bürgermeister auf Kosten des
Rechtsträgers der Bestattungsanlage die Umbettung jener Leichen anzuordnen, die innerhalb dieser Frist bestattet worden
sind.“ Die heutige Fassung hat diesen Satz nicht.

**§ 20 Abs 8** (seit 1. August 2019) Satz 1 und 2: „Der Rechtsträger einer Bestattungsanlage oder dessen Rechtsnachfolger hat
im Falle der Auflassung oder Stilllegung der Bestattungsanlage sowie des Erlöschens des Rechts zur Verwendung der
Bestattungsanlage (§ 21) für eine ordnungsgemäße Bestattung der Leichenreste und eine ordnungsgemäße Beisetzung der
Aschenreste (Urnen) in einer anderen Bestattungsanlage zu sorgen. Kommt der Rechtsträger oder dessen Rechtsnachfolger
seiner Verpflichtung nicht nach, hat ihm der Bürgermeister dies mit Bescheid aufzutragen.“

**§ 22 Abs 3:** „Die Bewilligung darf nur versagt werden, wenn die Beisetzung in der Bewilligung (§ 20) nach der Art der
Sonderbestattungsanlage keine Deckung hat oder sonst sanitäre Interessen verletzt werden.“

**§ 23 Abs 1** Satz 2: „Das Material von Särgen und die Sargausstattung müssen so beschaffen sein, daß keine Gefahr für
Menschen, die Umwelt oder die Einäscherungsanlage entstehen kann.“

**§ 23 Abs 2:** „In ausgemauerten Grabstellen dürfen nur Metallsärge mit verlöteten Metalleinsätzen verwendet werden.“

**§ 27 Abs 1:** „Verlangt die Gemeinde für die Benützung von Bestattungsstätten (z.B. Grabstellen, Urnennischen,
Urnengräber) ein privatrechtliches Entgelt, darf dieses nicht höher bemessen werden, als es zur Verzinsung und Tilgung der
für die Errichtung, Erhaltung und den Betrieb der Bestattungsanlage aufgewendeten Beträge erforderlich ist.“

## Geltungsbeginn

Die modellierten Stichtage je Paragraph: § 17, § 19 und § 27 ab 1. April 2012, § 20 (Umbettung nach Abs 7), § 21 und
§ 22 ab 1. Jänner 2014, § 18 seit 1. Jänner 1972 (im RIS eine Fassung; frühere Änderungen des Wortlauts bildet das
Dokument nicht ab), § 23 ab 2. September 1999 (das RIS führt `LKT12000296` ab 1972, das Übergangsrecht zu LGBl. Nr. 50/1998,
Art III Abs 2, ließ aber mit Metall ausgelegte Holzsärge in ausgemauerten Grabstellen noch ein Jahr ab 1. September 1998
zu; nach der Zählung des § 902 Abs 2 ABGB kann dieses Jahr den 1. September 1999 noch einschließen, als Lesart. Für die
Zeit bis dahin sagt das Modell nichts), § 23a ab 1. August 2019 (frühere Fassungen nicht gelesen), § 20
Abs 2 bis 4 ab 1. Jänner 2014. Für Tage davor sagt das Modell nichts (`none`). § 27 galt von 1. Jänner 1972 bis 31. März
2012 in der Fassung `LKT12000300` (‚Grabstätten oder Urnennischen‘); das Modell rechnet sie nicht.

Übergangsrecht: Rechtskräftige Bewilligungen nach dem früheren Recht bleiben aufrecht (LGBl. Nr. 24/2012, Art II Abs 3); nicht
mehr vorgesehene Anforderungen müssen bewilligte Anlagen nicht mehr erfüllen (Abs 4). Das Modell prüft Anträge und Pflichten
nach dem Recht des Stichtags, nicht den Bestand einer alten Bewilligung. LGBl. Nr. 61/2019 enthält für § 20 keine
Übergangsregel.

## Lesarten

* § 17 Abs 6 zählt ‚insbesondere‘ auf: Wer nicht genannt ist (etwa Verwandte fünften Grades der Seitenlinie), ist `offen`,
  nicht ausgeschlossen. Die bloße Vereinsmitgliedschaft begründet keine Zugehörigkeit (Abs 5 Satz 2).
* § 19 Abs 3 Satz 2 und 3: ‚darf absehen‘ (Größe) ist Ermessen (`offen`), ‚hat abzusehen‘ (Art der Anlage) eine Pflicht.
* § 20 Abs 7 alte Fassung: ‚letzte Erdbestattungen vor weniger als 20 Jahren‘: Der Jahrestag zwanzig Jahre nach der letzten
  Erdbestattung zählt nicht mehr als ‚weniger als 20 Jahre‘ (Lesart). Die Übergangsbestimmungen der Novellen wurden
  nicht gelesen; `umbettungAnordnungAlt` fragt nach dem Tag der Auflassung.
* § 22 Abs 3: Die Bewilligung darf nur aus den zwei Gründen versagt werden.
* § 23 sagt nichts zu Särgen, die weder in einem Erdgrab noch in einer ausgemauerten Grabstelle stehen (etwa offen in
  einem Bestattungsraum); dort gilt nur Abs 1 Satz 2, sonst `offen`. VwGH 24. 9. 2003, 2003/11/0079
  (ECLI:AT:VWGH:2003:2003110079.X00) gibt eine Stellungnahme der Landesverwaltung dazu wieder, entscheidet die Frage aber
  nicht.
* § 23 Abs 1 Satz 2 (Gefahrlosigkeit des Materials) gilt für alle Särge, auch in ausgemauerten Grabstellen.
* § 17 Abs 3 und 4: Eine Urnenstätte dient ausschließlich der Leichenasche, eine Leiche darf dort nicht bestattet werden.
* § 21 Abs 3: Am Tag der Bewilligung selbst darf verwendet werden.
* § 23 Abs 1: ‚gleichwertiges verrottbares Material‘ ist eine Wertung; Holz und Metall sind genannt.
* § 27 Abs 1 gilt nur für das privatrechtliche Entgelt einer Gemeinde; Gebühren nach Bundesrecht bleiben unberührt (Abs 2).

## Befunde

* **Verwandte vierten Grades der Seitenlinie zählen zur Familie, fünften Grades nennt das Gesetz nicht
  (`familie_seitenlinie_grenze`).**
* **Bei der Auflassung sorgt seit 1. August 2019 der Rechtsträger dafür, dass Leichenreste und Urnen in eine andere Anlage
  kommen, ohne Rücksicht auf das Alter der Gräber (`sorgeFuerReste`). Bis 31. Juli 2019 ordnete der Bürgermeister die
  Umbettung nur an, wenn die letzten Erdbestattungen weniger als zwanzig Jahre zurücklagen (`umbettung_anordnung_alt`).**
* **Ein Metallsarg ist in Kärnten für das Erdgrab genannt, in der Steiermark nicht (`KtnBStG.Anlagen.sarg_erdgrab`,
  `StmkLBG.Ueberfuehrung.metallsarg_erde_gruft`).**

## Rechtsprechung

Wortsuche am 28. Dezember 2026 bei VwGH und LVwG nach ‚Kärntner Bestattungsgesetz‘: Keine Entscheidung legt eine Regel dieses
Moduls aus. VwGH 24. 9. 2003, 2003/11/0079 (ECLI:AT:VWGH:2003:2003110079.X00) und 15. 7. 2003, 2003/05/0070 betreffen die
Wiederaufnahme von Verfahren zu einem Bestattungsraum.

## Nicht modelliert

* § 17 Abs 7 (Einäscherungsanlagen als Bestandteile) und Abs 8 (allgemeine Sorgepflichten des Rechtsträgers); § 19 Abs 4
  (Platz für Leichenteile und Gebeine), Abs 6 (Naturbestattungsflächen) und Abs 9 (Verordnung).
* § 20 Abs 1 (Bewilligungspflicht), Abs 5 (Personenkreis im Bescheid), Abs 7 im Übrigen (Auflagen, Nachnutzung der
  Grundfläche) und Abs 9 (später freigelegte Reste sind auf Kosten des Rechtsträgers zu bestatten); § 21 Abs 1 (Anzeige
  der Fertigstellung); § 22 Abs 1 (jede Beisetzung in einer Sonderanlage braucht eine Bewilligung).
* § 23 Abs 3 (Desinfektionsmittel nach dem ‚Stand der Wissenschaften‘), § 26 (Ordnung; Mindestdauer und Mitteilung
  stehen in `KtnBStG.Grab`), § 27 Abs 2 (Gebühren nach Bundesrecht), § 27a (Enteignung, `KtnBStG.Grab`).

@nicht-modelliert 10000046/p17/abs7: Einäscherungsanlagen als Bestandteile von Anlagen, in diesem Paket nicht modelliert
@nicht-modelliert 10000046/p17/abs8: allgemeine Sorgepflichten des Rechtsträgers, in diesem Paket nicht modelliert
@nicht-modelliert 10000046/p19/abs4: Platz für Leichenteile und Gebeine samt Bestimmung des Rechtsträgers, in diesem Paket nicht modelliert
@nicht-modelliert 10000046/p19/abs6: Kennzeichnung und Wege der Naturbestattungsflächen, in diesem Paket nicht modelliert
@nicht-modelliert 10000046/p19/abs9: Verordnungsermächtigung der Landesregierung
@nicht-modelliert 10000046/p20/abs1: Bewilligungspflicht, Partei und Antragsrecht, in diesem Paket nicht modelliert
@nicht-modelliert 10000046/p20/abs5: Personenkreis im Bescheid, in diesem Paket nicht modelliert
@nicht-modelliert 10000046/p20/abs9: Bestattung später freigelegter Reste auf Kosten des Rechtsträgers, in diesem Paket nicht modelliert
@nicht-modelliert 10000046/p21/abs1: Anzeige der Fertigstellung, in diesem Paket nicht modelliert
@nicht-modelliert 10000046/p22/abs1: Bewilligung je Beisetzung in einer Sonderanlage und Antragsrecht, in diesem Paket nicht modelliert
@nicht-modelliert 10000046/p23/t1/satz1: Überschrift, kein Regelungsgehalt
@nicht-modelliert 10000046/p23/abs3: Desinfektionsmittel nach dem Stand der Wissenschaften, in diesem Paket nicht modelliert
@nicht-modelliert 10000046/p23a/abs2a: Entnahme einer symbolischen Aschenmenge samt Rangfolge der Angehörigen, in diesem Paket nicht modelliert
@nicht-modelliert 10000046/p27/abs2: Vorbehalt bundesgesetzlicher Gebührenermächtigungen
@nicht-modelliert 10000046/p17/abs5/satz1: Begriffsbestimmung der Sonderbestattungsanlage ohne eigene Rechtsfolge
@nicht-modelliert 10000046/p17/abs5/satz3: Verweis auf § 13 für die Art der Bestattung, in diesem Paket nicht modelliert
-/

-- Modultabelle: §§ 17 bis 23a und 27 K-BStG (Kärnten) | `familie_seitenlinie_grenze`, `umbettung_anordnung_alt`, `sarg_erdgrab`

namespace AustrianLawLean.KtnBStG.Anlagen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Geltungsbeginn der Fassungen der §§ 17, 19 und 27. -/
def inKraft2012 : Datum := ⟨2012, 4, 1⟩

/-- Geltungsbeginn der Fassungen der §§ 20 bis 22. -/
def inKraft2014 : Datum := ⟨2014, 1, 1⟩

/-- Geltungsbeginn der heutigen Fassung der §§ 20, 22 und 23a. -/
def inKraft2019 : Datum := ⟨2019, 8, 1⟩

/-- Geltungsbeginn des § 18. -/
def inKraft1972 : Datum := ⟨1972, 1, 1⟩

/-- Ab diesem Tag rechnet das Modell § 23 (Ende des Übergangsjahres nach LGBl. Nr. 50/1998). -/
def inKraft1999 : Datum := ⟨1999, 9, 2⟩

/-- Ergebnis nur für Tage ab `beginn`. -/
def ab {α : Type} (beginn stichtag : Datum) (f : α) : Option α :=
  if Datum.le beginn stichtag then some f else none

/-! ## § 17: Arten und Familie -/

/-- § 17 Abs 2: Arten der Bestattungsanlagen.
@key 10000046/p17/abs2 -/
inductive Anlage where
  | friedhof
  | urnenstaette
  | sonderbestattungErdbestattung
  | sonderbestattungAsche
  deriving DecidableEq, Repr

/-- Beziehung zu einem Angehörigen des begrenzten Personenkreises (§ 17 Abs 6). Der Grad ist der Grad der Seitenlinie. -/
inductive Beziehung where
  | ehegatte
  | eingetragenerPartner
  | verwandtGeradeLinie
  | verwandtSeitenlinie (grad : Nat)
  | verschwaegertGeradeLinie
  | verschwaegertSeitenlinie (grad : Nat)
  | wahlOderPflege
  | lebensgemeinschaft
  | kindOderEnkelDesPartners
  | nurVereinsmitglied
  | andere
  deriving DecidableEq, Repr

/-- § 17 Abs 5 und 6: Zählt die Beziehung zur Familie? `none`: vor dem 1. April 2012 oder ein Grad der Seitenlinie unter 2,
den es nicht gibt. Was nicht aufgezählt ist, ist `offen` (‚insbesondere‘).
@key 10000046/p17/abs5/satz2
@key 10000046/p17/abs6 -/
def familie (stichtag : Datum) (b : Beziehung) : Option Wertung :=
  if Datum.lt stichtag inKraft2012 then none
  else match b with
    | .ehegatte | .eingetragenerPartner | .verwandtGeradeLinie | .verschwaegertGeradeLinie | .wahlOderPflege
    | .lebensgemeinschaft | .kindOderEnkelDesPartners => some .ja
    | .verwandtSeitenlinie g => if g < 2 then none else some (if g ≤ 4 then .ja else .offen)
    | .verschwaegertSeitenlinie g => if g < 2 then none else some (if g == 2 then .ja else .offen)
    | .nurVereinsmitglied => some .nein
    | .andere => some .offen

/-- **Satz:** Der vierte Grad der Seitenlinie zählt, der fünfte ist offen; bei Verschwägerten zählt der zweite, der dritte
ist offen. -/
theorem familie_seitenlinie_grenze :
    familie ⟨2026, 3, 1⟩ (.verwandtSeitenlinie 4) = some .ja ∧ familie ⟨2026, 3, 1⟩ (.verwandtSeitenlinie 5) = some .offen ∧
    familie ⟨2026, 3, 1⟩ (.verschwaegertSeitenlinie 2) = some .ja ∧
    familie ⟨2026, 3, 1⟩ (.verschwaegertSeitenlinie 3) = some .offen := by decide

/-- § 17 Abs 1, 3 bis 5: Darf in dieser Anlage bestattet oder beigesetzt werden? `ort`: `none` heißt außerhalb einer
Bestattungsanlage; `leiche`: eine Leiche (sonst Leichenasche); `naturbestattungsanlage`: der Friedhof dient ausschließlich
Naturbestattungen (Abs 3 Satz 2); `zumKreis`: der Verstorbene gehört zum begrenzten
Personenkreis. Ja heißt nur: § 17 steht nicht entgegen.
@key 10000046/p17/abs1
@key 10000046/p17/abs3
@key 10000046/p17/abs4 -/
def bestattungsortZulaessig (stichtag : Datum) (ort : Option Anlage) (leiche naturbestattungsanlage : Bool)
    (zumKreis : Wertung) :
    Option Wertung :=
  ab inKraft2012 stichtag <|
    match ort with
    | none => .nein
    | some .friedhof => Wertung.ofBool (!(naturbestattungsanlage && leiche))
    | some .urnenstaette => Wertung.ofBool (!leiche)
    | some .sonderbestattungErdbestattung => zumKreis
    | some .sonderbestattungAsche => Wertung.und (Wertung.ofBool (!leiche)) zumKreis

/-! ## § 18 und § 19: Bereitstellung, Lage und Ausstattung -/

/-- § 18: Muss die Gemeinde die Anlage bereitstellen und erhalten? `notwendig`: die Notwendigkeit ist gegeben.
@key 10000046/p18 -/
def bereitzustellen (stichtag : Datum) (a : Anlage) (notwendig : Wertung) : Option Wertung :=
  ab inKraft1972 stichtag <|
    match a with
    | .friedhof | .urnenstaette => notwendig
    | _ => .nein

/-- § 19 Abs 1: Darf die Anlage auf dieser Fläche errichtet werden? `widmungPasst`: die Widmung nach dem Raumordnungsrecht
lässt sie zu; `bodenPasst`: Bodenbeschaffenheit und Lage genügen den sanitätspolizeilichen Anforderungen. Für
Sonderbestattungsanlagen gilt Satz 1 nicht; Satz 2 gilt für Erdbestattungen.
@key 10000046/p19/abs1 -/
def flaecheGeeignet (stichtag : Datum) (a : Anlage) (erdbestattung widmungPasst bodenPasst : Bool) : Option Bool :=
  ab inKraft2012 stichtag <|
    match a with
    | .friedhof | .urnenstaette => widmungPasst && (!erdbestattung || bodenPasst)
    | .sonderbestattungErdbestattung => bodenPasst
    | .sonderbestattungAsche => !erdbestattung || bodenPasst

/-- Was an die Stelle der Einfriedung tritt. -/
inductive Einfriedung where
  | zaunNoetig
  | kennzeichnungGenuegt
  | keine
  deriving DecidableEq, Repr

/-- § 19 Abs 2: `naturbestattungsanlage` ist ein Friedhof, der ausschließlich Naturbestattungen dient.
@key 10000046/p19/abs2 -/
def einfriedung (stichtag : Datum) (a : Anlage) (inGebaeude naturbestattungsanlage : Bool) : Option Einfriedung :=
  ab inKraft2012 stichtag <|
    if a == .friedhof && naturbestattungsanlage then .kennzeichnungGenuegt
    else if (a == .sonderbestattungErdbestattung || a == .sonderbestattungAsche) && inGebaeude then .keine
    else .zaunNoetig

/-- Ergebnis zu den Erfordernissen des § 19 Abs 3 (Betriebsgebäude, sanitäre Anlagen, Parkplätze und so weiter). -/
inductive Absehen where
  /-- Sonderbestattungsanlage: Satz 1 gilt nicht. -/
  | keinErfordernis
  | mussAbsehen
  | darfAbsehen
  | erforderlich
  | offen
  deriving DecidableEq, Repr

/-- § 19 Abs 3: `artEntbehrlich`: wegen der Art der Anlage keine Notwendigkeit; `groesseEntbehrlich`: wegen der Größe,
insbesondere sanitär, keine Notwendigkeit. Die Pflicht (Satz 3) geht dem Ermessen (Satz 2) vor.
@key 10000046/p19/abs3 -/
def absehen (stichtag : Datum) (a : Anlage) (artEntbehrlich groesseEntbehrlich : Wertung) : Option Absehen :=
  ab inKraft2012 stichtag <|
    if a == .sonderbestattungErdbestattung || a == .sonderbestattungAsche then .keinErfordernis
    else match artEntbehrlich, groesseEntbehrlich with
      | .ja, _ => .mussAbsehen
      | .nein, .ja => .darfAbsehen
      | .nein, .nein => .erforderlich
      | _, _ => .offen

/-- § 19 Abs 5: Muss die Anlage eine Aufbahrungshalle haben? `halleInGemeinde`: eine entsprechende Halle besteht;
`vertrag`: ihre Nutzung ist vertraglich sichergestellt.
@key 10000046/p19/abs5 -/
def aufbahrungshalleNoetig (stichtag : Datum) (a : Anlage) (halleInGemeinde vertrag : Bool) : Option Bool :=
  ab inKraft2012 stichtag <|
    match a with
    | .friedhof | .urnenstaette => !(halleInGemeinde && vertrag)
    | _ => false

/-- § 19 Abs 7: Darf eine Erd-Sonderbestattungsanlage in einem Gebäude errichtet werden? `aufenthaltsgebaeude`: ein Gebäude
zum dauernden oder vorübergehenden Aufenthalt von Menschen; `anstandGewahrt`: Ort und Art verstoßen nicht gegen den
öffentlichen Anstand.
@key 10000046/p19/abs7 -/
def erdsonderanlageZulaessig (stichtag : Datum) (aufenthaltsgebaeude baulichGetrennt gesonderterZugang : Bool)
    (anstandGewahrt : Wertung) : Option Wertung :=
  ab inKraft2012 stichtag
    (Wertung.und (Wertung.ofBool (!aufenthaltsgebaeude || (baulichGetrennt && gesonderterZugang))) anstandGewahrt)

/-- § 19 Abs 8: Aschen-Sonderbestattungsanlage. `naturbestattung`: dann braucht es keine verschließbare Einrichtung.
@key 10000046/p19/abs8 -/
def aschensonderanlageZulaessig (stichtag : Datum) (naturbestattung verschliessbarGeschuetzt : Bool)
    (anstandGewahrt : Wertung) : Option Wertung :=
  ab inKraft2012 stichtag
    (Wertung.und (Wertung.ofBool (naturbestattung || verschliessbarGeschuetzt)) anstandGewahrt)

/-! ## § 20: Bewilligung -/

/-- § 20 Abs 2 lit a bis j: die Unterlagen. -/
inductive Unterlage where
  | projektbeschreibung
  | baubeschreibungAnlagen
  | plaene
  | betriebsbeschreibung
  | eigentumsnachweis
  | geologischesGutachten
  | hallenvertrag
  | baubeschreibungHalle
  | ordnungsentwurf
  | absehensansuchen
  deriving DecidableEq, Repr

/-- § 20 Abs 2 lit a bis j: Ist die Unterlage dem Antrag anzuschließen? `bauliches`: Anlagen im Sinne des § 19 Abs 3 sind
geplant; `erdbestattung`: Erdbestattungen sollen durchgeführt werden; `halleGeplant`; `absehen`: es wird um Absehen
ersucht.
@key 10000046/p20/abs2 -/
def anzuschliessen (stichtag : Datum) (a : Anlage) (bauliches erdbestattung halleGeplant absehen : Bool) (u : Unterlage) :
    Option Bool :=
  let sonder := a == .sonderbestattungErdbestattung || a == .sonderbestattungAsche
  ab inKraft2014 stichtag <|
    match u with
    | .projektbeschreibung | .plaene | .eigentumsnachweis => true
    | .baubeschreibungAnlagen => bauliches
    | .betriebsbeschreibung => !sonder
    | .geologischesGutachten => erdbestattung
    | .hallenvertrag => !sonder && !halleGeplant
    | .baubeschreibungHalle => halleGeplant
    | .ordnungsentwurf => !sonder
    | .absehensansuchen => absehen

/-- Ergebnis des Antrags auf Errichtung oder wesentliche Änderung. -/
inductive Antrag where
  | zuErteilen
  /-- Unterlagen fehlen: Verbesserung nach § 13 Abs 3 AVG (Abs 3). -/
  | verbesserung
  | nichtZuErteilen
  | offen
  deriving DecidableEq, Repr

/-- § 20 Abs 3 und 4: `unterlagenVollstaendig`; `voraussetzungen`: § 19 liegt vor; `durchAuflagen`: die fehlenden
Voraussetzungen können durch Auflagen geschaffen werden.
@key 10000046/p20/abs3
@key 10000046/p20/abs4 -/
def antragErrichtung (stichtag : Datum) (unterlagenVollstaendig : Bool) (voraussetzungen durchAuflagen : Wertung) :
    Option Antrag :=
  ab inKraft2014 stichtag <|
    if !unterlagenVollstaendig then .verbesserung
    else match Wertung.oder voraussetzungen durchAuflagen with
      | .ja => .zuErteilen
      | .nein => .nichtZuErteilen
      | .offen => .offen

/-- § 20 Abs 7 in der Fassung vom 1. Jänner 2014 bis 31. Juli 2019: Hat der Bürgermeister bei der Auflassung die Umbettung
anzuordnen? `letzteErdbestattung`: Tag der letzten Erdbestattung. `none` vor 2014 und ab 1. August 2019: Dann gilt Abs 8
(`sorgeFuerReste`).
@key 10000046/p20/abs7 -/
def umbettungAnordnungAlt (auflassung letzteErdbestattung : Datum) : Option Bool :=
  if Datum.lt auflassung inKraft2019 then
    ab inKraft2014 auflassung (Datum.lt auflassung (Datum.plusJahre letzteErdbestattung 20))
  else none

/-- **Satz:** Die Anordnung nach Abs 7 alter Fassung trifft nur, wenn die letzte Erdbestattung weniger als zwanzig Jahre
zurückliegt; ab dem 1. August 2019 sagt diese Funktion nichts mehr. -/
theorem umbettung_anordnung_alt :
    umbettungAnordnungAlt ⟨2019, 7, 31⟩ ⟨2010, 5, 5⟩ = some true ∧
    umbettungAnordnungAlt ⟨2019, 8, 1⟩ ⟨2010, 5, 5⟩ = none ∧
    umbettungAnordnungAlt ⟨2019, 7, 31⟩ ⟨1999, 7, 31⟩ = some false ∧
    umbettungAnordnungAlt ⟨2019, 7, 31⟩ ⟨1999, 8, 1⟩ = some true ∧
    umbettungAnordnungAlt ⟨2013, 12, 31⟩ ⟨2010, 5, 5⟩ = none := by decide +kernel

/-! ## § 20 Abs 8: Leichen- und Aschenreste -/

/-- Wer für die Reste zu sorgen hat. -/
inductive Sorge where
  | rechtstraeger
  /-- Der Bürgermeister trägt dem Rechtsträger die Pflicht mit Bescheid auf. -/
  | bescheidAnRechtstraeger
  | buergermeister
  deriving DecidableEq, Repr

/-- § 20 Abs 8 Satz 1 bis 3 in der Fassung ab 1. August 2019: `kommtNach`: der Rechtsträger erfüllt seine Pflicht;
`bescheidWirkt`: nach einem Auftrag erfüllt er sie.
@key 10000046/p20/abs8 -/
def sorgeFuerReste (stichtag : Datum) (kommtNach bescheidWirkt : Bool) : Option Sorge :=
  ab inKraft2019 stichtag <|
    if kommtNach then .rechtstraeger
    else if bescheidWirkt then .bescheidAnRechtstraeger
    else .buergermeister

/-- § 20 Abs 8 Satz 4: Darf die Gemeinde Rückgriff nehmen? `gemeindeSorgte`, `kostenErwachsen`.
@key 10000046/p20/abs8 -/
def rueckgriff (stichtag : Datum) (gemeindeSorgte kostenErwachsen : Bool) : Option Bool :=
  ab inKraft2019 stichtag (gemeindeSorgte && kostenErwachsen)

/-! ## § 21 und § 22: Verwendung und Beisetzung -/

/-- § 21 Abs 3 Satz 1: Darf die Anlage an diesem Tag verwendet werden? Ja heißt nur: § 21 steht nicht entgegen (ein Verbot
nach § 24 Abs 2 ist nicht geprüft). `bewilligtAm`: Tag der Bewilligung zur Verwendung,
`none` ohne Bewilligung.
@key 10000046/p21/abs3/satz1 -/
def verwendungZulaessig (tag : Datum) (bewilligtAm : Option Datum) : Option Bool :=
  ab inKraft2014 tag <|
    match bewilligtAm with
    | none => false
    | some d => Datum.le d tag

/-- § 21 Abs 2: Ist zum Augenschein ein ärztlicher Sachverständiger beizuziehen?
@key 10000046/p21/abs2 -/
def aerztlicherSachverstaendiger (stichtag : Datum) (a : Anlage) : Option Bool :=
  ab inKraft2014 stichtag (a != .sonderbestattungAsche)

/-- § 21 Abs 3 Satz 2: Ist die Verwendung zu bewilligen? Die Anlage muss § 19 und der Bewilligung nach § 20 entsprechen.
@key 10000046/p21/abs3/satz2 -/
def verwendungZuBewilligen (stichtag : Datum) (entsprichtParagraph19 entsprichtBewilligung : Wertung) : Option Wertung :=
  ab inKraft2014 stichtag (Wertung.und entsprichtParagraph19 entsprichtBewilligung)

/-- § 22 Abs 2: die Angaben, die der Antrag auf Beisetzung enthalten muss. -/
inductive Beisetzungsangabe where
  | letzteBeisetzung
  | enterdigungenUndZusammenlegungen
  | freieStellen
  | tagDerBeisetzung
  | versargungOderUrne
  deriving DecidableEq, Repr

/-- § 22 Abs 2: Enthält der Antrag alle Angaben?
@key 10000046/p22/abs2 -/
def antragVollstaendig (stichtag : Datum) (angaben : List Beisetzungsangabe) : Option Bool :=
  ab inKraft2014 stichtag <|
    [Beisetzungsangabe.letzteBeisetzung, .enterdigungenUndZusammenlegungen, .freieStellen, .tagDerBeisetzung,
      .versargungOderUrne].all (angaben.contains ·)

/-- § 22 Abs 3: Ergebnis des Antrags auf Beisetzung in einer Sonderbestattungsanlage. `ohneDeckung`: die Beisetzung
hat in der Bewilligung nach der Art der Anlage keine Deckung; `sanitaetVerletzt`. Ja heißt: die Bewilligung darf nicht
versagt werden.
@key 10000046/p22/abs3 -/
def beisetzungNichtZuVersagen (stichtag : Datum) (ohneDeckung sanitaetVerletzt : Wertung) : Option Wertung :=
  ab inKraft2014 stichtag (Wertung.nicht (Wertung.oder ohneDeckung sanitaetVerletzt))

/-! ## § 23 und § 23a: Särge und Urnen -/

/-- Sargmaterial in Kärnten. -/
inductive Sarg where
  | holz
  | metall
  | anderesMaterial
  | metallMitVerloetetenEinsaetzen
  deriving DecidableEq, Repr

/-- Wo der Sarg beigesetzt wird. § 23 nennt das Erdgrab (Abs 1) und die ausgemauerte Grabstelle (Abs 2). -/
inductive Grabart where
  | erdgrab
  | ausgemauert
  /-- Weder noch, etwa ein offen aufgestellter Sarg in einem Bestattungsraum. -/
  | sonstige
  deriving DecidableEq, Repr

/-- § 23 Abs 1 und 2: `gefahrlos`: Material und Ausstattung sind für Menschen, Umwelt und Einäscherungsanlage gefahrlos;
`dicht`; `zerfallNichtBehindert`;
`gleichwertigVerrottbar` nur für anderes Material. Metall mit verlöteten Einsätzen ist ein Metallsarg. Außerhalb von Erdgrab
und ausgemauerter Grabstelle regelt § 23 nur die Gefahrlosigkeit; im Übrigen `offen`.
@key 10000046/p23/abs1
@key 10000046/p23/abs2 -/
def sargZulaessig (stichtag : Datum) (g : Grabart) (s : Sarg) (dicht zerfallNichtBehindert : Bool)
    (gleichwertigVerrottbar gefahrlos : Wertung) : Option Wertung :=
  ab inKraft1999 stichtag <| Wertung.und gefahrlos <|
    match g with
    | .ausgemauert => Wertung.ofBool (s == .metallMitVerloetetenEinsaetzen)
    | .sonstige => .offen
    | .erdgrab =>
      let grund := Wertung.ofBool (dicht && zerfallNichtBehindert)
      match s with
      | .holz | .metall | .metallMitVerloetetenEinsaetzen => grund
      | .anderesMaterial => Wertung.und grund gleichwertigVerrottbar

/-- **Satz:** Ein Metallsarg ist für das Erdgrab genannt, in der ausgemauerten Grabstelle braucht er verlötete Einsätze. -/
theorem sarg_erdgrab :
    sargZulaessig ⟨2026, 3, 1⟩ .erdgrab .metall true true .offen .ja = some .ja ∧
    sargZulaessig ⟨2026, 3, 1⟩ .ausgemauert .metall true true .offen .ja = some .nein ∧
    sargZulaessig ⟨2026, 3, 1⟩ .ausgemauert .metallMitVerloetetenEinsaetzen true true .offen .ja = some .ja ∧
    sargZulaessig ⟨2026, 3, 1⟩ .ausgemauert .holz true true .offen .ja = some .nein := by decide

/-- § 23a Abs 1: Genügt die Urne? `verschliessbar`, `gekennzeichnet` (Zuordnung zur Leiche), `pietaet`: nicht verletzend
gestaltet; `naturbestattung` mit `verrottbar`.
@key 10000046/p23a/abs1 -/
def urneGenuegt (stichtag : Datum) (verschliessbar gekennzeichnet naturbestattung verrottbar : Bool) (pietaet : Wertung) :
    Option Wertung :=
  ab inKraft2019 stichtag
    (Wertung.und (Wertung.ofBool (verschliessbar && gekennzeichnet && (!naturbestattung || verrottbar))) pietaet)

/-- § 23a Abs 2: Ist das Vermischen der Asche mehrerer Leichen verboten? `kindUndMutter`: die Asche eines tot- oder
neugeborenen Kindes mit der der Mutter; `verstreutInAnlage`: bei einer Naturbestattung in einer Bestattungsanlage
verstreut.
@key 10000046/p23a/abs2 -/
def vermischenVerboten (stichtag : Datum) (kindUndMutter verstreutInAnlage : Bool) : Option Bool :=
  ab inKraft2019 stichtag (!kindUndMutter && !verstreutInAnlage)

/-- Wer die Urne erhalten kann. -/
inductive UrnenEmpfaenger where
  | rechtstraegerAnlage
  | bestattungsunternehmen
  /-- Person mit vergleichbarer behördlicher Bewilligung für die Beisetzung oder Verwahrung außerhalb Kärntens. -/
  | bewilligteAusserhalbKaerntens
  | sonst
  deriving DecidableEq, Repr

/-- § 23a Abs 3: Darf die Urne an diesen Empfänger versendet oder ausgefolgt werden?
@key 10000046/p23a/abs3 -/
def urneAusfolgen (stichtag : Datum) (e : UrnenEmpfaenger) : Option Bool :=
  ab inKraft2019 stichtag (e != .sonst)

/-! ## § 27: Entgelt -/

/-- § 27 Abs 1: Hält das Entgelt der Gemeinde die Grenze ein? `aufwandCent`: der zur Verzinsung und Tilgung
erforderliche Betrag, anteilig für diese Benützung (die Aufteilung regelt das Gesetz nicht).
@key 10000046/p27/abs1 -/
def entgeltZulaessig (stichtag : Datum) (entgeltCent aufwandCent : Nat) : Option Bool :=
  ab inKraft2012 stichtag (decide (entgeltCent ≤ aufwandCent))

/-! ## Beispiele -/

example : familie ⟨2026, 3, 1⟩ .nurVereinsmitglied = some .nein ∧ familie ⟨2026, 3, 1⟩ .ehegatte = some .ja ∧
    familie ⟨2026, 3, 1⟩ .andere = some .offen ∧ familie ⟨2026, 3, 1⟩ (.verwandtSeitenlinie 1) = none ∧
    familie ⟨2026, 3, 1⟩ (.verwandtSeitenlinie 2) = some .ja ∧ familie ⟨2012, 3, 31⟩ .ehegatte = none := by decide
example : bereitzustellen ⟨2026, 3, 1⟩ .friedhof .ja = some .ja ∧ bereitzustellen ⟨2026, 3, 1⟩ .urnenstaette .nein = some .nein ∧
    bereitzustellen ⟨2026, 3, 1⟩ .sonderbestattungAsche .ja = some .nein := by decide
example : flaecheGeeignet ⟨2026, 3, 1⟩ .friedhof true true true = some true ∧
    flaecheGeeignet ⟨2026, 3, 1⟩ .friedhof true false true = some false ∧
    flaecheGeeignet ⟨2026, 3, 1⟩ .friedhof true true false = some false ∧
    flaecheGeeignet ⟨2026, 3, 1⟩ .urnenstaette false true false = some true ∧
    flaecheGeeignet ⟨2026, 3, 1⟩ .sonderbestattungErdbestattung true false true = some true ∧
    flaecheGeeignet ⟨2026, 3, 1⟩ .sonderbestattungAsche false false false = some true := by decide
example : einfriedung ⟨2026, 3, 1⟩ .friedhof false false = some .zaunNoetig ∧
    einfriedung ⟨2026, 3, 1⟩ .friedhof false true = some .kennzeichnungGenuegt ∧
    einfriedung ⟨2026, 3, 1⟩ .sonderbestattungAsche true false = some .keine ∧
    einfriedung ⟨2026, 3, 1⟩ .sonderbestattungErdbestattung false false = some .zaunNoetig ∧
    einfriedung ⟨2026, 3, 1⟩ .friedhof true false = some .zaunNoetig := by decide
example : absehen ⟨2026, 3, 1⟩ .friedhof .ja .nein = some .mussAbsehen ∧
    absehen ⟨2026, 3, 1⟩ .friedhof .nein .ja = some .darfAbsehen ∧
    absehen ⟨2026, 3, 1⟩ .urnenstaette .nein .nein = some .erforderlich ∧
    absehen ⟨2026, 3, 1⟩ .urnenstaette .offen .ja = some .offen ∧
    absehen ⟨2026, 3, 1⟩ .sonderbestattungAsche .nein .nein = some .keinErfordernis := by decide
example : bestattungsortZulaessig ⟨2026, 3, 1⟩ none true false .ja = some .nein ∧
    bestattungsortZulaessig ⟨2026, 3, 1⟩ (some .friedhof) true false .nein = some .ja ∧
    bestattungsortZulaessig ⟨2026, 3, 1⟩ (some .urnenstaette) true false .ja = some .nein ∧
    bestattungsortZulaessig ⟨2026, 3, 1⟩ (some .urnenstaette) false false .nein = some .ja ∧
    bestattungsortZulaessig ⟨2026, 3, 1⟩ (some .sonderbestattungErdbestattung) true false .offen = some .offen ∧
    bestattungsortZulaessig ⟨2026, 3, 1⟩ (some .sonderbestattungAsche) true false .ja = some .nein ∧
    bestattungsortZulaessig ⟨2026, 3, 1⟩ (some .sonderbestattungAsche) false false .ja = some .ja := by decide
example : sorgeFuerReste ⟨2026, 3, 1⟩ true false = some .rechtstraeger ∧
    sorgeFuerReste ⟨2026, 3, 1⟩ false true = some .bescheidAnRechtstraeger ∧
    sorgeFuerReste ⟨2026, 3, 1⟩ false false = some .buergermeister ∧
    rueckgriff ⟨2026, 3, 1⟩ true true = some true ∧ rueckgriff ⟨2026, 3, 1⟩ true false = some false ∧
    rueckgriff ⟨2026, 3, 1⟩ false true = some false ∧ sorgeFuerReste ⟨2019, 7, 31⟩ true true = none := by decide
example : antragVollstaendig ⟨2026, 3, 1⟩
      [.letzteBeisetzung, .enterdigungenUndZusammenlegungen, .freieStellen, .tagDerBeisetzung, .versargungOderUrne] =
      some true ∧
    antragVollstaendig ⟨2026, 3, 1⟩ [.letzteBeisetzung, .freieStellen] = some false := by decide
example : aufbahrungshalleNoetig ⟨2026, 3, 1⟩ .friedhof true true = some false ∧
    aufbahrungshalleNoetig ⟨2026, 3, 1⟩ .friedhof true false = some true ∧
    aufbahrungshalleNoetig ⟨2026, 3, 1⟩ .urnenstaette false true = some true ∧
    aufbahrungshalleNoetig ⟨2026, 3, 1⟩ .sonderbestattungAsche false false = some false := by decide
example : erdsonderanlageZulaessig ⟨2026, 3, 1⟩ true true true .ja = some .ja ∧
    erdsonderanlageZulaessig ⟨2026, 3, 1⟩ true false true .ja = some .nein ∧
    erdsonderanlageZulaessig ⟨2026, 3, 1⟩ true true false .ja = some .nein ∧
    erdsonderanlageZulaessig ⟨2026, 3, 1⟩ false false false .ja = some .ja ∧
    erdsonderanlageZulaessig ⟨2026, 3, 1⟩ false false false .nein = some .nein := by decide
example : aschensonderanlageZulaessig ⟨2026, 3, 1⟩ false true .ja = some .ja ∧
    aschensonderanlageZulaessig ⟨2026, 3, 1⟩ false false .ja = some .nein ∧
    aschensonderanlageZulaessig ⟨2026, 3, 1⟩ true false .ja = some .ja ∧
    aschensonderanlageZulaessig ⟨2026, 3, 1⟩ true false .nein = some .nein := by decide
example : anzuschliessen ⟨2026, 3, 1⟩ .friedhof true true false false .hallenvertrag = some true ∧
    anzuschliessen ⟨2026, 3, 1⟩ .friedhof true true true false .hallenvertrag = some false ∧
    anzuschliessen ⟨2026, 3, 1⟩ .friedhof true true true false .baubeschreibungHalle = some true ∧
    anzuschliessen ⟨2026, 3, 1⟩ .sonderbestattungAsche false false false false .betriebsbeschreibung = some false ∧
    anzuschliessen ⟨2026, 3, 1⟩ .sonderbestattungErdbestattung false true false false .ordnungsentwurf = some false ∧
    anzuschliessen ⟨2026, 3, 1⟩ .sonderbestattungErdbestattung false true false false .geologischesGutachten = some true ∧
    anzuschliessen ⟨2026, 3, 1⟩ .urnenstaette false false false false .geologischesGutachten = some false ∧
    anzuschliessen ⟨2026, 3, 1⟩ .urnenstaette false false false true .absehensansuchen = some true ∧
    anzuschliessen ⟨2026, 3, 1⟩ .urnenstaette true false false false .baubeschreibungAnlagen = some true ∧
    anzuschliessen ⟨2026, 3, 1⟩ .urnenstaette false false false false .eigentumsnachweis = some true := by decide
example : antragErrichtung ⟨2026, 3, 1⟩ false .ja .ja = some .verbesserung ∧
    antragErrichtung ⟨2026, 3, 1⟩ true .ja .nein = some .zuErteilen ∧
    antragErrichtung ⟨2026, 3, 1⟩ true .nein .ja = some .zuErteilen ∧
    antragErrichtung ⟨2026, 3, 1⟩ true .nein .nein = some .nichtZuErteilen ∧
    antragErrichtung ⟨2026, 3, 1⟩ true .nein .offen = some .offen := by decide
example : verwendungZulaessig ⟨2026, 3, 1⟩ none = some false ∧
    verwendungZulaessig ⟨2026, 3, 1⟩ (some ⟨2026, 3, 1⟩) = some true ∧
    verwendungZulaessig ⟨2026, 3, 1⟩ (some ⟨2026, 3, 2⟩) = some false ∧
    aerztlicherSachverstaendiger ⟨2026, 3, 1⟩ .sonderbestattungAsche = some false ∧
    aerztlicherSachverstaendiger ⟨2026, 3, 1⟩ .sonderbestattungErdbestattung = some true ∧
    verwendungZuBewilligen ⟨2026, 3, 1⟩ .ja .ja = some .ja ∧ verwendungZuBewilligen ⟨2026, 3, 1⟩ .ja .nein = some .nein ∧
    verwendungZuBewilligen ⟨2026, 3, 1⟩ .nein .ja = some .nein := by decide +kernel
example : beisetzungNichtZuVersagen ⟨2026, 3, 1⟩ .nein .nein = some .ja ∧
    beisetzungNichtZuVersagen ⟨2026, 3, 1⟩ .ja .nein = some .nein ∧
    beisetzungNichtZuVersagen ⟨2026, 3, 1⟩ .nein .ja = some .nein ∧
    beisetzungNichtZuVersagen ⟨2026, 3, 1⟩ .offen .nein = some .offen := by decide
example : sargZulaessig ⟨2026, 3, 1⟩ .erdgrab .holz false true .ja .ja = some .nein ∧
    sargZulaessig ⟨2026, 3, 1⟩ .erdgrab .holz true false .ja .ja = some .nein ∧
    sargZulaessig ⟨2026, 3, 1⟩ .erdgrab .anderesMaterial true true .offen .ja = some .offen ∧
    sargZulaessig ⟨2026, 3, 1⟩ .erdgrab .anderesMaterial true true .ja .ja = some .ja ∧
    sargZulaessig ⟨2026, 3, 1⟩ .erdgrab .holz true true .ja .nein = some .nein ∧
    sargZulaessig ⟨2026, 3, 1⟩ .ausgemauert .metallMitVerloetetenEinsaetzen true true .ja .offen = some .offen ∧
    sargZulaessig ⟨1999, 9, 1⟩ .ausgemauert .holz true true .ja .ja = none ∧
    sargZulaessig ⟨1999, 9, 2⟩ .ausgemauert .holz true true .ja .ja = some .nein ∧
    sargZulaessig ⟨2026, 3, 1⟩ .sonstige .holz false false .ja .ja = some .offen ∧
    sargZulaessig ⟨2026, 3, 1⟩ .sonstige .metall true true .ja .nein = some .nein := by decide
example : urneGenuegt ⟨2026, 3, 1⟩ true true false false .ja = some .ja ∧ urneGenuegt ⟨2026, 3, 1⟩ false true false false .ja = some .nein ∧
    urneGenuegt ⟨2026, 3, 1⟩ true false false false .ja = some .nein ∧ urneGenuegt ⟨2026, 3, 1⟩ true true true false .ja = some .nein ∧
    urneGenuegt ⟨2026, 3, 1⟩ true true true true .nein = some .nein ∧ urneGenuegt ⟨2019, 7, 31⟩ true true false false .ja = none := by decide
example : vermischenVerboten ⟨2026, 3, 1⟩ false false = some true ∧ vermischenVerboten ⟨2026, 3, 1⟩ true false = some false ∧
    vermischenVerboten ⟨2026, 3, 1⟩ false true = some false := by decide
example : urneAusfolgen ⟨2026, 3, 1⟩ .rechtstraegerAnlage = some true ∧ urneAusfolgen ⟨2026, 3, 1⟩ .bestattungsunternehmen = some true ∧
    urneAusfolgen ⟨2026, 3, 1⟩ .bewilligteAusserhalbKaerntens = some true ∧ urneAusfolgen ⟨2026, 3, 1⟩ .sonst = some false := by decide
example : entgeltZulaessig ⟨2026, 3, 1⟩ 10000 10000 = some true ∧ entgeltZulaessig ⟨2026, 3, 1⟩ 10001 10000 = some false ∧
    entgeltZulaessig ⟨2012, 3, 31⟩ 1 10000 = none := by decide

example : bestattungsortZulaessig ⟨2026, 3, 1⟩ (some .friedhof) true true .ja = some .nein ∧
    bestattungsortZulaessig ⟨2026, 3, 1⟩ (some .friedhof) false true .ja = some .ja := by decide

end AustrianLawLean.KtnBStG.Anlagen
