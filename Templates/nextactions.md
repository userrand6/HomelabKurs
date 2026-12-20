```tasks

# This requires the `tasks` plugin

# All uncompleted tasks
not done

# From notes not inside my templates folder
root does not include "/templates"

# Only show from notes that are tagged #project
#filter by function task.file.tags.find((tag) => tag.includes("project")) && true || false

# Only from notes that have been scheduled in the past
filter by function \
    const scheduled = window.moment(task.file.property('scheduled')); \
    return scheduled ? scheduled.isBefore(moment().add(1, 'day'), 'day') : false 

# Oldest first
sort by function task.file.property('due')

# This combination of group and limit is the trick to show only the FIRST unchecked checkbox in a note, and is why I'm using the tasks plugin
group by function task.filename
limit groups to 1 task

# No screen vomit please
#hide edit button
#hide task count
```

