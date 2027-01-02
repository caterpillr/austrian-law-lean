import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Steiermärkisches Agrargemeinschaftengesetz 1985: Antrag auf Spezialteilung und Zulässigkeit der Teilung (§ 2 Abs 3, § 11 Abs 1 und 3)

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Agrargemeinschaftengesetz 1985 (Steiermark, Gesetzesnummer `20000882`), Gesamtfassung abgerufen am 2. Jänner 2027
(Zwischenspeicher `.ris-cache/GF_LrStmk_20000882_2027-01-02.html`).
Fassung: § 11 (`LST40012619`, seit 23. Jänner 1986, unverändert), § 2 (`LST40012610`, seit 16. November 2001; die Fassung von 1986 bis
15. November 2001 ist nicht gelesen).

Wortlaut (Auszug):

* § 2 Abs 3: „Agrargemeinschaften mit mindestens 5 Mitgliedern sind körperschaftlich einzurichten (§ 43).“
* § 11 Abs 1: Die Einleitung eines Spezialteilungsverfahrens „hat über Antrag zu erfolgen, wenn mindestens ein Drittel der an der
  agrarischen Gemeinschaft beteiligten Parteien sich für die Teilung ausspricht.“
* § 11 Abs 3: „Eine Teilung (General- oder Spezialteilung) ist nur zulässig, wenn dadurch die pflegliche Behandlung und zweckmäßige
  Bewirtschaftung der einzelnen Teile nicht gefährdet wird und wenn die Aufhebung der Gemeinschaft nicht allgemein volkswirtschaftlichen
  Interessen oder besonderen Interessen der Landeskultur abträglich ist.“

## Geltungsbeginn

§ 11 gilt seit 23. Jänner 1986 unverändert. § 2 gilt seit 16. November 2001. Die Anmerkung zu Abs 3 nennt die Novelle LGBl. Nr. 78/2001,
§ 69 Abs 3 nennt für § 2 nur Abs 2; welche Fassung von Abs 3 gilt, ist nicht geklärt. Vor dem 16. November 2001 sagt `koerperschaftPflichtAm`
deshalb `offen`.

## Lesarten und Annahmen

* **Antrag und Einleitung (§ 11 Abs 1).** Der Drittel-Antrag begründet die Einleitung. Nach VwGH 2009/07/0036 (2011-12-22) genügt für die
  Einleitung die Antragslegitimation; die Voraussetzungen des § 11 Abs 3 werden dann nicht geprüft. Die Teilung selbst hängt an § 11 Abs 3.
* **Drittel.** „Mindestens ein Drittel“ heißt: Zahl der Zustimmenden mal drei ist mindestens Zahl der Parteien (Kopfzahl, nicht nach
  Anteilen). Die Parteien werden gezählt; ob eine Partei beteiligt ist, ist Eingabe.
* **Negativbedingungen (§ 11 Abs 3).** Nach VwGH 97/07/0075 (2001-04-26) sind die beiden Bedingungen kumulativ und Negativbedingungen.
  Ein Teilungshindernis ist `nein`. Der Wortlaut („nur zulässig, wenn“) nennt nur notwendige Bedingungen; nach dem Rechtssatz ist die Teilung
  zu bewilligen, wenn keines der Hindernisse hervorkommt. Das Modell folgt ihm: Stehen beide Hindernisse als nicht gegeben fest, `ja`.
  Für die Singularteilung (Ausscheidung einzelner Mitglieder) begründet ein rein privates Interesse keine Zulässigkeit (LVwG Steiermark
  53.27-390/2025, 2025-10-22): Es ersetzt die Bedingungen des § 11 Abs 3 nicht; eine weitere Bedingung nennt der Rechtssatz nicht.
* **Körperschaft (§ 2 Abs 3).** Die Pflicht gilt ab fünf Mitgliedern. Darunter sagt der Text nichts, daher `offen`. VwGH 2004/06/0119
  (2005-11-29) hält Agrargemeinschaften nach diesem Gesetz für Körperschaften des öffentlichen Rechts, auch ohne ausdrückliche Bestimmung;
  das Modell nimmt das nicht in die Pflicht auf.
* **§ 2 Abs 2 ist nicht gebaut.** VwGH 98/07/0074 (2001-07-27) lässt statt dreier Eigentümer auch drei walzende Anteilsberechtigte
  zählen; die Dreizahl selbst bleibt danach Bedingung. Das Modell rechnet sie nicht.

## Befunde

* Eine Spezialteilung mit einem Drittel der Parteien als Antrag ist über den Antrag einzuleiten (`drittelAntrag`, `ja`); die Teilung selbst
  ist damit noch nicht zulässig, das entscheidet § 11 Abs 3 (`teilungZulaessig`).
* Ein Teilungshindernis (Gefährdung der pfleglichen Behandlung oder abträgliche Aufhebung) macht die Teilung `nein`. Steht fest,
  dass keines der beiden vorliegt, ist sie nach der Rechtsprechung des VwGH zulässig (`stmk_teilung_zulaessig_gdw`).

## Rechtsprechung

* VwGH Ra 2026/07/0039 (2026-06-23), ECLI:AT:VWGH:2026:RA2026070039.L03: Teilung, nicht schon die Einleitung, nur zulässig, wenn die
  Bedingungen des § 11 Abs 3 erfüllt sind; für die Einleitung kommt es nur auf die Antragslegitimation an (§ 11 Abs 1). Auslegung.
* VwGH 2009/07/0036 (2011-12-22), ECLI:AT:VWGH:2011:2009070036.X02: Bei einem Antrag auf Singularteilung ist das Verfahren einzuleiten, ohne dass vorab § 11 Abs 3
  geprüft wird (Auslegung).
* VwGH 97/07/0075 (2001-04-26), ECLI:AT:VWGH:2001:1997070075.X03: Die Bedingungen des § 11 Abs 3 sind kumulative Negativbedingungen;
  kommt kein Teilungshindernis hervor, ist die Teilung zu bewilligen (`stmk_teilung_zulaessig_gdw`).
* LVwG Steiermark 53.27-390/2025 (2025-10-22), ECLI:AT:LVWGST:2025:LVwG.53.27.390.2025: ein rein privates Interesse begründet keine Zulässigkeit.
* VwGH 98/07/0074 (2001-07-27), ECLI:AT:VWGH:2001:1998070074.X01, zu § 2 Abs 2 (auch drei walzende Anteilsberechtigte zählen).
* VwGH 2004/06/0119 (2005-11-29), ECLI:AT:VWGH:2005:2004060119.X03, zur Körperschaft des öffentlichen Rechts.

## Nicht modelliert

* @nicht-modelliert 20000882/p2/abs1: Entstehung der Agrargemeinschaft durch die Stammsitzliegenschaften; Begriff, keine Zahl.
* @nicht-modelliert 20000882/p2/abs2: Grundstücke als agrargemeinschaftlich (drei Eigentümer oder andere Bedingungen, VwGH 98/07/0074); gebaut ist keine Zahl.
* @nicht-modelliert 20000882/p11/abs2: Amtswegige Einleitung (Allgemeinheit, Entwässerung); Ermessen, keine Zahl.
* Die Wirkung einer Teilung auf Mitglieder und Nutzungsrechte (§§ 7 bis 10, 14 bis 18) ist nicht gebaut.
-/

-- Modultabelle: §§ 2 Abs 3, 11 Abs 1 und 3 Stmk. AgrGG 1985, VwGH zu den Teilungshindernissen | `stmk_teilung_hindernis_nein`, `stmk_teilung_zulaessig_gdw`

namespace AustrianLawLean.StmkAgrG.Teilung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- § 2 Abs 3: Agrargemeinschaften mit mindestens fünf Mitgliedern sind körperschaftlich einzurichten. Ab fünf Mitgliedern `ja`, sonst
    `offen`, weil der Text darunter nichts verlangt und auch nichts ausschließt.
    @key p2/abs3
    -/
def koerperschaftPflicht (mitglieder : Nat) : Wertung :=
  if 5 ≤ mitglieder then .ja else .offen

/-- Erster Tag der Fassung von § 2 Abs 3 nach der Anmerkung (16. November 2001); siehe Dateikopf. -/
def geltungsbeginn2Abs3 : Datum := ⟨2001, 11, 16⟩

/-- `koerperschaftPflicht` mit dem Stichtag: vor dem 16. November 2001 ist die Fassung nicht gelesen, also `offen`. -/
def koerperschaftPflichtAm (tag : Datum) (mitglieder : Nat) : Wertung :=
  if Datum.lt tag geltungsbeginn2Abs3 then .offen else koerperschaftPflicht mitglieder

/-- § 11 Abs 1 Satz 2: Soll die Teilung nur durch Ausscheidung einzelner Mitglieder unter Aufrechterhaltung der Gemeinschaft erfolgen,
    genügt der Antrag der ausscheidenden Mitglieder. `ja`, wenn sie es beantragen; sonst `offen`.
    @key p11/abs1/satz2
    -/
def ausscheidungAntrag (ausscheidendBegehrt : Bool) : Wertung :=
  if ausscheidendBegehrt then .ja else .offen

/-- § 11 Abs 1: Einleitung der Spezialteilung über Antrag, wenn mindestens ein Drittel der Parteien zustimmt. Kopfzahl; `3 * zustimmend`
    muss mindestens die Zahl der Parteien erreichen. `ja`, wenn der Drittelanteil erreicht ist; sonst `offen`, weil dann der Antrag
    nicht allein trägt (Amtsverfahren nach § 11 Abs 2 oder andere Gründe). Unmögliche Eingaben (mehr Zustimmende als Parteien oder keine
    Partei) ergeben `none`.
    @key p11/abs1
    -/
def drittelAntrag (parteien zustimmend : Nat) : Option Wertung :=
  if parteien = 0 ∨ parteien < zustimmend then none
  else if parteien ≤ 3 * zustimmend then some .ja
  else some .offen

/-- § 11 Abs 3: Eine Teilung ist nur zulässig, wenn keine Gefährdung der pfleglichen Behandlung und keine abträgliche Aufhebung vorliegt.
    Eingaben sind die Tatsachen als Wertungen (`.ja` heißt: das Hindernis liegt vor). Ein Hindernis ergibt `nein`; steht
    fest, dass keines vorliegt, `ja` (VwGH 97/07/0075: dann ist die Teilung zu bewilligen); sonst `offen`.
    @key p11/abs3
    -/
def teilungZulaessig (gefaehrdet abtraeglich : Wertung) : Wertung :=
  Wertung.nicht (Wertung.oder gefaehrdet abtraeglich)

/-! ## Sätze -/

/-- Beispiel: Vor dem 16. November 2001 ist die Pflicht nicht gelesen (`offen`), danach gilt die Grenze von fünf Mitgliedern. -/
example : koerperschaftPflichtAm ⟨2001, 11, 15⟩ 5 = .offen ∧ koerperschaftPflichtAm ⟨2001, 11, 16⟩ 5 = .ja := by decide

/-- Beispiel: Für das Ausscheiden einzelner Mitglieder genügt ihr Antrag; ohne Antrag bleibt es offen. -/
example : ausscheidungAntrag true = .ja ∧ ausscheidungAntrag false = .offen := by decide

/-- Beispiel: Bei vier Parteien reicht eine Zustimmung nicht (ein Viertel), zwei reichen (mehr als ein Drittel). -/
example : drittelAntrag 4 1 = some .offen ∧ drittelAntrag 4 2 = some .ja := by decide

/-- Beispiel: Bei drei Parteien genügt eine Zustimmung genau (ein Drittel). -/
example : drittelAntrag 3 1 = some .ja ∧ drittelAntrag 3 0 = some .offen := by decide

/-- Beispiel: Mehr Zustimmende als Parteien oder keine Partei sind unmögliche Eingaben. -/
example : drittelAntrag 2 3 = none ∧ drittelAntrag 0 0 = none := by decide

/-- Jedes der beiden Teilungshindernisse allein macht die Teilung `nein`, egal was das andere Merkmal ergibt. -/
theorem stmk_teilung_hindernis_nein (g a : Wertung) (h : g = .ja ∨ a = .ja) : teilungZulaessig g a = .nein := by
  unfold teilungZulaessig
  cases g <;> cases a <;> simp_all [Wertung.oder, Wertung.nicht]

/-- Rechtsprechungssatz (VwGH 97/07/0075, ECLI:AT:VWGH:2001:1997070075.X03): Die Teilung ist genau dann zulässig, wenn feststeht, dass
    keines der beiden Hindernisse vorliegt. Der Wortlaut allein nennt nur notwendige Bedingungen. -/
theorem stmk_teilung_zulaessig_gdw (g a : Wertung) : teilungZulaessig g a = .ja ↔ g = .nein ∧ a = .nein := by
  cases g <;> cases a <;> decide

/-- Beispiel: Ist eines der Hindernisse offen, bleibt die Teilung `offen`; liegt keines vor, ist sie zulässig. -/
example : teilungZulaessig .nein .offen = .offen ∧ teilungZulaessig .nein .nein = .ja := by decide

end AustrianLawLean.StmkAgrG.Teilung
