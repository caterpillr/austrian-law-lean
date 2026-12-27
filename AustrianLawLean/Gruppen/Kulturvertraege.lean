import AustrianLawLean.Gruppen.KulturvertraegeListe

/-!
# Gruppe ‚Zweiseitige Verträge über Schule, Studium, Kultur und Wissenschaft‘: Abfragen und Sätze

Welche zweiseitigen Verträge über Zeugnisse und Abschlüsse, Kultur und Bildung, Wissenschaft, Film, Schulen und Kulturgut
führt das RIS mit einem Staat? Schema und Instanzen stehen in `AustrianLawLean/Gruppen/KulturvertraegeListe.lean` (erzeugt
von `tools/laendervertraege.py` aus `site/laendervertraege.json`, denselben Daten wie die Seite „Schule, Studium, Kultur und
Wissenschaft“). Die Liste gibt Titel und Fundstellen wieder, nicht den Inhalt der Verträge.

Fassung: Verzeichnis der Vorschriften vom 9. Dezember 2026, Fundstellen, Kopfvermerke und gelesene Artikel abgerufen am
27. Dezember 2026. Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Befunde

* Einen Eintrag zu Zeugnissen und Abschlüssen führt die Liste mit Deutschland, Italien, der Schweiz, Liechtenstein,
  Slowenien und Ungarn, nicht mit Tschechien und der Slowakei; mit beiden führt sie Kulturverträge
  (`kultur_zeugnisse_nachbarn`).

## Nicht modelliert

* Ob ein bestimmtes Zeugnis oder ein bestimmter Grad gleichwertig ist: Studienlisten, Staatsangehörigkeit, Bedingungen und
  Verfahren der einzelnen Verträge sowie die Nostrifizierung (§ 90 UG, § 75 SchUG).
* Berufszugang, Unionsrecht und ob ein alter Vertrag noch angewendet wird.
* Die mehrseitigen Übereinkommen und die Verträge unter „Weitere Verträge“ der Seite. Kein Eintrag heißt nicht, dass es
  keinen Vertrag gibt oder ein Zeugnis nicht anerkannt wird.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Zweiseitige Verträge über Schule, Studium, Kultur und Wissenschaft laut RIS, je Staat | `mit`, `eigene`, `hat`, `kultur_zeugnisse_nachbarn`

namespace AustrianLawLean.Gruppen.Kulturvertraege

/-- Die Einträge zu einem Staat, auch Nachträge. -/
def mit (s : Staat) : List Vertrag := vertraege.filter (·.staat = s)

/-- Die Einträge einer Spalte, die nicht bloß Nachtrag zu einem anderen Vertrag sind. -/
def eigene (s : Staat) (a : Art) : List Vertrag := (mit s).filter fun v => v.art = a && !v.nachtrag

/-- Steht in der Liste ein solcher Eintrag? `false` heißt nur: kein zweiseitiger Eintrag dieser Art in der Tabelle. -/
def hat (s : Staat) (a : Art) : Bool := !(eigene s a).isEmpty

set_option maxRecDepth 8000 in
/-- Kein Vertrag steht in derselben Spalte zweimal für denselben Staat. -/
theorem kultur_eintraege_eindeutig : (vertraege.map fun v => (v.staat, v.gesetzesnummer, v.art)).Nodup := by
  decide +kernel

/-- Ein Eintrag zu Zeugnissen und Abschlüssen steht mit den genannten Nachbarstaaten in der Liste, mit Tschechien und der
    Slowakei nicht, obwohl es mit beiden Kulturverträge gibt. -/
theorem kultur_zeugnisse_nachbarn :
    (∀ s ∈ [Staat.deutschland, .italien, .schweiz, .liechtenstein, .slowenien, .ungarn], hat s .zeugnisse = true) ∧
      ∀ s ∈ [Staat.tschechien, .slowakei], hat s .zeugnisse = false ∧ hat s .kultur = true := by
  decide +kernel

-- Beispiele zur Abfrage
example : hat .israel .film = true := by decide +kernel
example : hat .albanien .kulturgut = true := by decide +kernel
example : hat .norwegen .film = false := by decide +kernel

end AustrianLawLean.Gruppen.Kulturvertraege
